From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps2patchelf: init at 1.0.0
Date: Mon, 12 May 2025 07:29:20 +0000
Message-ID: <406377.patch.3129e2b389b5@nixpkgs.nixlore.dev>
In-Reply-To: <406377@nixpkgs.nixlore.dev>
References: <406377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406377/commits/3129e2b389b59e9768084db1839b3655bad7e02f
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ps/ps2patchelf/deps.json         |  1 +
 pkgs/by-name/ps/ps2patchelf/package.nix       | 40 +++++++++++++++++++
 .../ps2patchelf/patches/fix_arg_check.patch   | 14 +++++++
 .../ps2patchelf/patches/target_net8.0.patch   | 26 ++++++++++++
 4 files changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ps/ps2patchelf/deps.json
 create mode 100644 pkgs/by-name/ps/ps2patchelf/package.nix
 create mode 100644 pkgs/by-name/ps/ps2patchelf/patches/fix_arg_check.patch
 create mode 100644 pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch

diff --git a/pkgs/by-name/ps/ps2patchelf/deps.json b/pkgs/by-name/ps/ps2patchelf/deps.json
new file mode 100644
index 000000000000..fe51488c7066
--- /dev/null
+++ b/pkgs/by-name/ps/ps2patchelf/deps.json
@@ -0,0 +1 @@
+[]
diff --git a/pkgs/by-name/ps/ps2patchelf/package.nix b/pkgs/by-name/ps/ps2patchelf/package.nix
new file mode 100644
index 000000000000..409592dc5353
--- /dev/null
+++ b/pkgs/by-name/ps/ps2patchelf/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchFromGitHub,
+  buildDotnetModule,
+  dotnetCorePackages,
+  lib,
+}:
+
+buildDotnetModule rec {
+  version = "1.0.0";
+  pname = "PS2PatchElf";
+
+  src = fetchFromGitHub {
+    owner = "CaptainSwag101";
+    repo = "PS2PatchElf";
+    tag = "v${version}";
+    hash = "sha256-iQL3tT71UOEFIYBdf9BNLUM4++Fm9qEhr77NkMCZdrU=";
+  };
+
+  patches = [
+    ./patches/target_net8.0.patch
+    ./patches/fix_arg_check.patch
+  ];
+
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+
+  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
+
+  nugetDeps = ./deps.json;
+
+  projectFile = "PS2PatchElf/PS2PatchElf.csproj";
+
+  meta = {
+    homepage = "https://github.com/CaptainSwag101/PS2PatchElf/";
+    description = "Very basic tool for converting PCSX2 .pnach cheats to game executable patches";
+    maintainers = [ lib.maintainers.gigahawk ];
+    mainProgram = "PS2PatchElf";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/ps/ps2patchelf/patches/fix_arg_check.patch b/pkgs/by-name/ps/ps2patchelf/patches/fix_arg_check.patch
new file mode 100644
index 000000000000..5e846eabe43c
--- /dev/null
+++ b/pkgs/by-name/ps/ps2patchelf/patches/fix_arg_check.patch
@@ -0,0 +1,14 @@
+diff --git a/PS2PatchElf/Program.cs b/PS2PatchElf/Program.cs
+index 8c0f1b4..78f4042 100644
+--- a/PS2PatchElf/Program.cs
++++ b/PS2PatchElf/Program.cs
+@@ -9,7 +9,7 @@ namespace PS2PatchElf
+     {
+         static void Main(string[] args)
+         {
+-            if (args.Length is not 2 or 3)
++            if (args.Length != 2 && args.Length != 3)
+             {
+                 Console.WriteLine("Improper number of arguments specified.\nPlease pass an input ELF/SLUS, a PNACH file, and optionally the patched ELF/SLUS's output path, in that order!");
+                 return;
+
diff --git a/pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch b/pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch
new file mode 100644
index 000000000000..420dfe7502c0
--- /dev/null
+++ b/pkgs/by-name/ps/ps2patchelf/patches/target_net8.0.patch
@@ -0,0 +1,26 @@
+diff --git a/PS2PatchElf/PS2PatchElf.csproj b/PS2PatchElf/PS2PatchElf.csproj
+index 3bfd30f..bb0c835 100644
+--- a/PS2PatchElf/PS2PatchElf.csproj
++++ b/PS2PatchElf/PS2PatchElf.csproj
+@@ -2,7 +2,7 @@
+
+   <PropertyGroup>
+     <OutputType>Exe</OutputType>
+-    <TargetFramework>net6.0</TargetFramework>
++    <TargetFramework>net8.0</TargetFramework>
+     <Nullable>enable</Nullable>
+   </PropertyGroup>
+
+diff --git a/PS2PatchLib/PS2PatchLib.csproj b/PS2PatchLib/PS2PatchLib.csproj
+index 4de8048..8d2b232 100644
+--- a/PS2PatchLib/PS2PatchLib.csproj
++++ b/PS2PatchLib/PS2PatchLib.csproj
+@@ -1,7 +1,7 @@
+ <Project Sdk="Microsoft.NET.Sdk">
+
+   <PropertyGroup>
+-    <TargetFramework>net6.0</TargetFramework>
++    <TargetFramework>net8.0</TargetFramework>
+     <Nullable>enable</Nullable>
+   </PropertyGroup>
+
