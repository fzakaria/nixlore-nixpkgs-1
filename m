From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] extract-dotnet-resources: init
Date: Mon, 14 Oct 2024 02:04:07 +0000
Message-ID: <348402.patch.c41f5e1cb349@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402/commits/c41f5e1cb3497759deedc066e0909f645330e842
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ex/extract-dotnet-resources/.gitignore    |  20 ++
 .../ex/extract-dotnet-resources/Program.cs    | 178 ++++++++++++++++++
 .../ex/extract-dotnet-resources/deps.json     |  37 ++++
 .../extract-dotnet-resources.csproj           |  16 ++
 .../ex/extract-dotnet-resources/global.json   |   6 +
 .../ex/extract-dotnet-resources/package.nix   |  25 +++
 6 files changed, 282 insertions(+)
 create mode 100644 pkgs/by-name/ex/extract-dotnet-resources/.gitignore
 create mode 100644 pkgs/by-name/ex/extract-dotnet-resources/Program.cs
 create mode 100644 pkgs/by-name/ex/extract-dotnet-resources/deps.json
 create mode 100644 pkgs/by-name/ex/extract-dotnet-resources/extract-dotnet-resources.csproj
 create mode 100644 pkgs/by-name/ex/extract-dotnet-resources/global.json
 create mode 100644 pkgs/by-name/ex/extract-dotnet-resources/package.nix

diff --git a/pkgs/by-name/ex/extract-dotnet-resources/.gitignore b/pkgs/by-name/ex/extract-dotnet-resources/.gitignore
new file mode 100644
index 000000000000..18a7d64e2ad3
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dotnet-resources/.gitignore
@@ -0,0 +1,20 @@
+# Build results
+bin/
+obj/
+artifacts/
+
+# User-specific files
+*.user
+.env
+
+# MSBuild Binary and Structured Log
+*.binlog
+
+# JetBrains Rider
+.idea/
+
+# VS Code
+.vscode/
+
+# Visual Studio
+.vs/
diff --git a/pkgs/by-name/ex/extract-dotnet-resources/Program.cs b/pkgs/by-name/ex/extract-dotnet-resources/Program.cs
new file mode 100644
index 000000000000..f674d410a83b
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dotnet-resources/Program.cs
@@ -0,0 +1,178 @@
+﻿using System.ComponentModel.DataAnnotations;
+using System.Text.RegularExpressions;
+using AsmResolver.DotNet;
+using AsmResolver.DotNet.Resources;
+using AsmResolver.IO;
+using Spectre.Console;
+using Spectre.Console.Cli;
+
+var app = new CommandApp<ExtractCommand>();
+app.Configure(config =>
+{
+    config.SetApplicationName("extract-dotnet-resources");
+
+    config.SetExceptionHandler((exception, _) =>
+    {
+        if (exception is CommandAppException { Pretty: { } pretty })
+        {
+            AnsiConsole.Write(pretty);
+            return;
+        }
+
+        AnsiConsole.WriteException(exception);
+    });
+});
+return app.Run(args);
+
+internal sealed class ExtractCommand : Command<ExtractCommand.Settings>
+{
+    public sealed class Settings : CommandSettings
+    {
+        [CommandArgument(0, "<assemblyPath>")]
+        [Required]
+        public required string AssemblyPath { get; init; }
+
+        [CommandArgument(1, "<patterns>")]
+        public string[] Patterns { get; init; } = [];
+
+        [CommandOption("-o|--output")]
+        public string? OutputDirectoryPath { get; init; }
+    }
+
+    private class Pattern(Regex regex)
+    {
+        public Regex Regex { get; } = regex;
+
+        private static Regex ConvertGlobToRegex(string pattern)
+        {
+            return new Regex(
+                "^" + Regex.Escape(pattern).Replace(@"\*", ".*").Replace(@"\?", ".") + "$",
+                RegexOptions.IgnoreCase | RegexOptions.Singleline
+            );
+        }
+
+        public static Pattern Create(string pattern)
+        {
+            var indexOfSlash = pattern.IndexOf('/');
+            if (indexOfSlash != -1)
+            {
+                var mainPattern = pattern[..indexOfSlash];
+                var subPattern = pattern[(indexOfSlash + 1)..];
+
+                return new SubPattern(ConvertGlobToRegex(mainPattern), ConvertGlobToRegex(subPattern));
+            }
+
+            return new Pattern(ConvertGlobToRegex(pattern));
+        }
+    }
+
+    private class SubPattern(Regex regex, Regex subRegex) : Pattern(regex)
+    {
+        public Regex SubRegex { get; } = subRegex;
+    }
+
+    private static bool IsResourceSet(BinaryStreamReader reader)
+    {
+        if (reader.Length < sizeof(uint)) return false;
+        return reader.ReadUInt32() == ResourceManagerHeader.Magic;
+    }
+
+    private static string Sanitize(string entryPath)
+    {
+        return entryPath.Replace('\0', '_').Replace('/', '_').Replace('\\', '_');
+    }
+
+    public override int Execute(CommandContext context, Settings settings)
+    {
+        var outputDirectoryPath = Path.GetFullPath(settings.OutputDirectoryPath ?? Directory.GetCurrentDirectory());
+        Directory.CreateDirectory(outputDirectoryPath);
+
+        var module = ModuleDefinition.FromFile(settings.AssemblyPath);
+
+        if (!module.Resources.Any())
+        {
+            AnsiConsole.MarkupLine("[red]Provided assembly has no resources[/]");
+            return 1;
+        }
+
+        var patterns = settings.Patterns.Select(Pattern.Create).ToArray();
+
+        foreach (var manifestResource in module.Resources)
+        {
+            if (manifestResource.Name is null) continue;
+
+            var matchingPatterns = patterns.Where(pattern => pattern.Regex.IsMatch(manifestResource.Name)).ToArray();
+            if (matchingPatterns.Length == 0)
+            {
+                continue;
+            }
+
+            if (manifestResource.TryGetReader(out var reader))
+            {
+                if (IsResourceSet(reader))
+                {
+                    if (!matchingPatterns.Any(pattern => pattern is SubPattern))
+                    {
+                        continue;
+                    }
+
+                    var resourceSet = ResourceSet.FromReader(reader);
+
+                    foreach (var entry in resourceSet)
+                    {
+                        if (entry == null) continue;
+
+                        if (matchingPatterns.OfType<SubPattern>().All(subPattern => !subPattern.SubRegex.IsMatch(entry.Name)))
+                        {
+                            continue;
+                        }
+
+                        AnsiConsole.MarkupLineInterpolated($"Extracting [darkcyan]{manifestResource.Name}[/][gray]/[/][cyan]{entry.Name}[/]");
+
+                        var path = Path.GetFullPath(Path.Combine(outputDirectoryPath, Sanitize(manifestResource.Name), Sanitize(entry.Name)));
+                        if (!path.StartsWith(outputDirectoryPath))
+                            throw new IOException("Extracting would have resulted in a file outside the specified destination directory");
+
+                        Directory.CreateDirectory(Path.GetDirectoryName(path)!);
+
+                        switch (entry.Data)
+                        {
+                            case byte[] bytes:
+                            {
+                                File.WriteAllBytes(path, bytes);
+                                break;
+                            }
+
+                            case string text:
+                            {
+                                File.WriteAllText(path, text);
+                                break;
+                            }
+
+                            default:
+                                throw new NotSupportedException($"Can't handle {entry.Data} ({entry.Type.FullName})");
+                        }
+                    }
+                }
+                else
+                {
+                    if (!matchingPatterns.Any(pattern => pattern is not SubPattern))
+                    {
+                        continue;
+                    }
+
+                    AnsiConsole.MarkupLineInterpolated($"Extracting [cyan]{manifestResource.Name}[/]");
+
+                    var path = Path.GetFullPath(Path.Combine(outputDirectoryPath, Sanitize(manifestResource.Name)));
+                    if (!path.StartsWith(outputDirectoryPath))
+                        throw new IOException("Extracting would have resulted in a file outside the specified destination directory");
+
+                    using var fileStream = File.Create(path);
+                    reader.WriteToOutput(new BinaryStreamWriter(fileStream));
+                }
+            }
+        }
+
+        return 0;
+    }
+}
diff --git a/pkgs/by-name/ex/extract-dotnet-resources/deps.json b/pkgs/by-name/ex/extract-dotnet-resources/deps.json
new file mode 100644
index 000000000000..97f75720d4a1
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dotnet-resources/deps.json
@@ -0,0 +1,37 @@
+[
+  {
+    "pname": "AsmResolver",
+    "version": "6.0.0-beta.1",
+    "hash": "sha256-ZW61z6Qmztdy2NaiqxvNcP5RWBIiIO6CWNnqYq0MwoA="
+  },
+  {
+    "pname": "AsmResolver.DotNet",
+    "version": "6.0.0-beta.1",
+    "hash": "sha256-VoTiIr2/r2my6sg2AOEeiqz9vZhWtq5mGaW2Hx90Uo4="
+  },
+  {
+    "pname": "AsmResolver.PE",
+    "version": "6.0.0-beta.1",
+    "hash": "sha256-tTU/flTxRJaC4gkmI/gctqIriGIMntkgTs51TqzcQlg="
+  },
+  {
+    "pname": "AsmResolver.PE.File",
+    "version": "6.0.0-beta.1",
+    "hash": "sha256-hPuFrpcm2VMiYEirsL4kYmAhOzjwjNXUklIfYJEonLo="
+  },
+  {
+    "pname": "Spectre.Console",
+    "version": "0.49.1",
+    "hash": "sha256-tqSVojyuQjuB34lXo759NOcyLgNIw815mKXJPq5JFDo="
+  },
+  {
+    "pname": "Spectre.Console.Analyzer",
+    "version": "1.0.0",
+    "hash": "sha256-Om2PRAfm4LoPImty4zpGo/uoqha6ZnuCU6iNcAvKiUE="
+  },
+  {
+    "pname": "Spectre.Console.Cli",
+    "version": "0.49.1",
+    "hash": "sha256-sar9rhft1ivDMj1kU683+4KxUPUZL+Fb++ewMA6RD4Q="
+  }
+]
diff --git a/pkgs/by-name/ex/extract-dotnet-resources/extract-dotnet-resources.csproj b/pkgs/by-name/ex/extract-dotnet-resources/extract-dotnet-resources.csproj
new file mode 100644
index 000000000000..d90214af4b15
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dotnet-resources/extract-dotnet-resources.csproj
@@ -0,0 +1,16 @@
+﻿<Project Sdk="Microsoft.NET.Sdk">
+    <PropertyGroup>
+        <OutputType>Exe</OutputType>
+        <TargetFramework>net9.0</TargetFramework>
+        <ImplicitUsings>enable</ImplicitUsings>
+        <Nullable>enable</Nullable>
+        <InvariantGlobalization>true</InvariantGlobalization>
+        <RootNamespace>ExtractDotNetResources</RootNamespace>
+    </PropertyGroup>
+
+    <ItemGroup>
+        <PackageReference Include="AsmResolver.DotNet" Version="6.0.0-beta.1" />
+        <PackageReference Include="Spectre.Console.Cli" Version="0.49.1" />
+        <PackageReference Include="Spectre.Console.Analyzer" Version="1.0.0" PrivateAssets="all" />
+    </ItemGroup>
+</Project>
diff --git a/pkgs/by-name/ex/extract-dotnet-resources/global.json b/pkgs/by-name/ex/extract-dotnet-resources/global.json
new file mode 100644
index 000000000000..66690f839786
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dotnet-resources/global.json
@@ -0,0 +1,6 @@
+{
+  "sdk": {
+    "version": "9.0.0",
+    "rollForward": "latestFeature"
+  }
+}
diff --git a/pkgs/by-name/ex/extract-dotnet-resources/package.nix b/pkgs/by-name/ex/extract-dotnet-resources/package.nix
new file mode 100644
index 000000000000..15886856b6ee
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dotnet-resources/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+}:
+buildDotnetModule {
+  name = "extract-dotnet-resources";
+
+  src = ./.;
+
+  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-runtime = dotnetCorePackages.runtime_9_0;
+
+  nugetDeps = ./deps.json;
+
+  meta = {
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ js6pak ];
+    mainProgram = "extract-dotnet-resources";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+  };
+}
