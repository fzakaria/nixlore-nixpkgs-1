From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Mon, 25 Nov 2024 23:01:37 +0000
Message-ID: <355753.c2499208507@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2499208507
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: This seems to have gone away in nixpkgs now, so no longer an issue.

Any ideas about this, which happens after pulling this in and attempting to upgrade to the net9 SDK? It only happens with a `.config/dotnet-tools.json` that [contains Fantomas](https://github.com/Smaug123/WoofWare.Myriad/blob/93a2d922990730e1e8ef59ca8d0469fcc7219bd1/.config/dotnet-tools.json#L5-L9); deleting Fantomas but keeping FSharp.Analyzers is fine.
```
> nix build .#default.passthru.fetch-deps && ./result nix/deps.nix
fetching dependencies for WoofWare.Myriad.Plugins
Running phase: unpackPhase
unpacking source archive /nix/store/23ygy509rwqv4vz47av39xp9safqpvf6-abhkjibr7vgp6nzb907n90pj6qd265jp-source
source root is abhkjibr7vgp6nzb907n90pj6qd265jp-source
Running phase: patchPhase
Running phase: configureNuget
The template "NuGet Config" was created successfully.

Processing post-creation actions...


Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
Unhandled exception: System.ArgumentException: '' is not a valid version string.
   at NuGet.Versioning.VersionRange.Parse(String value, Boolean allowFloating)
   at Newtonsoft.Json.Serialization.JsonSerializerInternalReader.DeserializeConvertable(JsonConverter converter, JsonReader reader, Type objectType, Object existingV
alue)
   at Newtonsoft.Json.Serialization.JsonSerializerInternalReader.ResolvePropertyAndCreatorValues(JsonObjectContract contract, JsonProperty containerProperty, JsonRea
der reader, Type objectType)
[snip]
   at Microsoft.DotNet.Cli.ToolPackage.ToolPackageDownloader.DownloadAndExtractPackage(PackageId packageId, INuGetPackageDownloader nugetPackageDownloader, String packagesRootPath, NuGetVersion packageVersion, PackageSourceLocation packageSourceLocation, Boolean includeUnlisted)
   at Microsoft.DotNet.Cli.ToolPackage.ToolPackageDownloader.<>c__DisplayClass8_0.<InstallPackage>b__0()
   at Microsoft.DotNet.Cli.TransactionalAction.Run[T](Func`1 action, Action commit, Action rollback)
   at Microsoft.DotNet.Tools.Tool.Restore.ToolRestoreCommand.InstallPackages(ToolManifestPackage package, Nullable`1 configFile)
   at System.Linq.Enumerable.ArraySelectIterator`2.Fill(ReadOnlySpan`1 source, Span`1 destination, Func`2 func)
   at System.Linq.Enumerable.ArraySelectIterator`2.ToArray()
   at System.Linq.Enumerable.ToArray[TSource](IEnumerable`1 source)
   at Microsoft.DotNet.Tools.Tool.Restore.ToolRestoreCommand.Execute()
   at System.CommandLine.Invocation.InvocationPipeline.Invoke(ParseResult parseResult)
   at System.CommandLine.ParseResult.Invoke()
   at Microsoft.DotNet.Cli.Program.ProcessArgs(String[] args, TimeSpan startupTime, ITelemetry telemetryClient)
```
(This is from https://github.com/Smaug123/WoofWare.Myriad/pull/302 at commit [2712bf2](https://github.com/Smaug123/WoofWare.Myriad/pull/302/commits/2712bf2a3bf3bb2809d52667624a7fb40bf4256c).)
