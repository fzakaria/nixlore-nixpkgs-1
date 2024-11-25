From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] dotnet-sdk/runtime/aspnetcore: 6.0 -> 8.0
Date: Mon, 25 Nov 2024 16:15:15 +0000
Message-ID: <359035.patch.d0fb02003ace@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/d0fb02003aceed1d182c6cabe49e63fce070f1ad
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bfaca46529ff6590600e6df3b376e88cf7c0c9e3)
---
 nixos/doc/manual/release-notes/rl-2411.section.md      | 4 ++++
 pkgs/build-support/writers/scripts.nix                 | 6 ++++++
 pkgs/by-name/al/alttpr-opentracker/package.nix         | 2 +-
 pkgs/by-name/am/am2rlauncher/package.nix               | 2 ++
 pkgs/by-name/az/azure-functions-core-tools/package.nix | 1 +
 pkgs/by-name/bo/boogie/package.nix                     | 2 ++
 pkgs/by-name/cy/cyclonedx-cli/package.nix              | 2 ++
 pkgs/by-name/da/dafny/package.nix                      | 2 ++
 pkgs/by-name/fo/formula/package.nix                    | 1 +
 pkgs/by-name/gh/gh-gei/package.nix                     | 2 ++
 pkgs/by-name/kn/knossosnet/package.nix                 | 2 ++
 pkgs/by-name/kr/kryptor/package.nix                    | 2 ++
 pkgs/by-name/ne/networkminer/package.nix               | 3 +++
 pkgs/by-name/ps/ps3-disc-dumper/package.nix            | 2 ++
 pkgs/by-name/vr/vrcadvert/package.nix                  | 3 +++
 pkgs/development/python-modules/pythonnet/default.nix  | 4 ++--
 pkgs/tools/X11/opentabletdriver/default.nix            | 2 ++
 pkgs/tools/games/scarab/default.nix                    | 2 ++
 pkgs/top-level/all-packages.nix                        | 6 +++---
 19 files changed, 44 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 2c9ff612c644..f0c8cc9b5a2b 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -763,6 +763,10 @@
   root. This is consistent with packaging guidelines and more friendly for FHS
   environments.
 
+- `dotnet-sdk`, `dotnet-runtime`, and `dotnet-aspnetcore` now point to dotnet 8
+  rather than dotnet 6. For packages that still need dotnet 6, use
+  `dotnet-sdk_6`, etc.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index cd9fcf4918eb..b096af009c97 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1173,11 +1173,17 @@ rec {
       };
 
       fsi = writeBash "fsi" ''
+        set -euo pipefail
         export HOME=$NIX_BUILD_TOP/.home
         export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
         export DOTNET_CLI_TELEMETRY_OPTOUT=1
         export DOTNET_NOLOGO=1
+        export DOTNET_SKIP_WORKLOAD_INTEGRITY_CHECK=1
         script="$1"; shift
+        (
+          ${lib.getExe dotnet-sdk} new nugetconfig
+          ${lib.getExe dotnet-sdk} nuget disable source nuget
+        ) > /dev/null
         ${lib.getExe dotnet-sdk} fsi --quiet --nologo --readline- ${fsi-flags} "$@" < "$script"
       '';
 
diff --git a/pkgs/by-name/al/alttpr-opentracker/package.nix b/pkgs/by-name/al/alttpr-opentracker/package.nix
index 2946ff08b2f0..68350d6e4748 100644
--- a/pkgs/by-name/al/alttpr-opentracker/package.nix
+++ b/pkgs/by-name/al/alttpr-opentracker/package.nix
@@ -28,7 +28,7 @@ buildDotnetModule rec {
 
   patches = [./remove-project.patch];
 
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
 
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/by-name/am/am2rlauncher/package.nix b/pkgs/by-name/am/am2rlauncher/package.nix
index 02a97b5ad008..5c88774e2bb8 100644
--- a/pkgs/by-name/am/am2rlauncher/package.nix
+++ b/pkgs/by-name/am/am2rlauncher/package.nix
@@ -18,6 +18,7 @@
 , glib-networking
 , wrapGAppsHook3
 , gsettings-desktop-schemas
+, dotnetCorePackages
 }:
 let
   am2r-run = buildFHSEnv {
@@ -54,6 +55,7 @@ buildDotnetModule {
     hash = "sha256-/nHqo8jh3sOUngbpqdfiQjUWO/8Uzpc5jtW7Ep4q6Wg=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   projectFile = "AM2RLauncher/AM2RLauncher.Gtk/AM2RLauncher.Gtk.csproj";
 
   nugetDeps = ./deps.nix;
diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
index 17c3a181ec9a..70986c14a92c 100644
--- a/pkgs/by-name/az/azure-functions-core-tools/package.nix
+++ b/pkgs/by-name/az/azure-functions-core-tools/package.nix
@@ -24,6 +24,7 @@ buildDotnetModule rec {
   pname = "azure-functions-core-tools";
   inherit src version;
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   dotnet-runtime = dotnetCorePackages.sdk_6_0;
   nugetDeps = ./deps.nix;
   useDotnetFromEnv = true;
diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index 14dac4749045..c1af929bdc67 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -3,6 +3,7 @@
   buildDotnetModule,
   fetchFromGitHub,
   z3,
+  dotnetCorePackages,
 }:
 
 buildDotnetModule rec {
@@ -16,6 +17,7 @@ buildDotnetModule rec {
     hash = "sha256-36aGVJEzaAwQgR11NI+v8c4cXm24iiXtiwjW6qd3qsE=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   projectFile = [ "Source/Boogie.sln" ];
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
index b664c29cd483..9b702601d3bc 100644
--- a/pkgs/by-name/cy/cyclonedx-cli/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-cli/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildDotnetModule
 , fetchFromGitHub
+, dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -14,6 +15,7 @@ buildDotnetModule rec {
     hash = "sha256-9G9g4bfH6EGSTZQlaiLsRjnryl+mQ3uNXdBUBVcKwlg=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   nugetDeps = ./deps.nix;
 
   preFixup = ''
diff --git a/pkgs/by-name/da/dafny/package.nix b/pkgs/by-name/da/dafny/package.nix
index 3f97765e6c18..2e3b0c1e911e 100644
--- a/pkgs/by-name/da/dafny/package.nix
+++ b/pkgs/by-name/da/dafny/package.nix
@@ -4,6 +4,7 @@
 , writeScript
 , jdk11
 , z3
+, dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -40,6 +41,7 @@ buildDotnetModule rec {
         --replace-warn "netstandard2.0;net452" net6.0
     '';
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   buildInputs = [ jdk11 ];
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/by-name/fo/formula/package.nix b/pkgs/by-name/fo/formula/package.nix
index bfaf2489bdf7..32475d019f10 100644
--- a/pkgs/by-name/fo/formula/package.nix
+++ b/pkgs/by-name/fo/formula/package.nix
@@ -11,6 +11,7 @@ buildDotnetModule rec {
     sha256 = "sha256-2ulv//YV3OqrfFltgUCeDe4rOPC0qqJ+80/D2lIoih8=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   nugetDeps = ./nuget.nix;
   projectFile = "Src/CommandLine/CommandLine.csproj";
 
diff --git a/pkgs/by-name/gh/gh-gei/package.nix b/pkgs/by-name/gh/gh-gei/package.nix
index a8e11244ae45..d6352b33d7ee 100644
--- a/pkgs/by-name/gh/gh-gei/package.nix
+++ b/pkgs/by-name/gh/gh-gei/package.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitHub
 , buildDotnetModule
+, dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -14,6 +15,7 @@ buildDotnetModule rec {
     hash = "sha256-F1sxT9wh/K6VP7n1SlmmvmHlcgxDJw6Rht2hPIiRFjE=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   projectFile = "src/gei/gei.csproj";
   nugetDeps = ./deps.nix; # File generated with `nix-build -A gh-gei.passthru.fetch-deps`.
 
diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
index 264904081c05..abeccf2efded 100644
--- a/pkgs/by-name/kn/knossosnet/package.nix
+++ b/pkgs/by-name/kn/knossosnet/package.nix
@@ -3,6 +3,7 @@
   , fetchFromGitHub
   , lib
   , openal
+  , dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -18,6 +19,7 @@ buildDotnetModule rec {
 
   patches = [ ./targetframework.patch ];
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   nugetDeps = ./deps.nix;
   executables = [ "Knossos.NET" ];
 
diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index 15029ab22e0c..a130ba4370c5 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildDotnetModule
 , fetchFromGitHub
+, dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -14,6 +15,7 @@ buildDotnetModule rec {
     hash = "sha256-BxUmDzmfvRelQDHb5uLcQ2YPL7ClxZNFGm/gQoDK8t8=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   projectFile = "src/Kryptor.sln";
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
index f83c6b3e2415..c3be596118ff 100644
--- a/pkgs/by-name/ne/networkminer/package.nix
+++ b/pkgs/by-name/ne/networkminer/package.nix
@@ -5,6 +5,7 @@
 , dos2unix
 , msbuild
 , mono
+, dotnetCorePackages
 }:
 buildDotnetModule rec {
   pname = "networkminer";
@@ -17,6 +18,8 @@ buildDotnetModule rec {
     sha256 = "1n2312acq5rq0jizlcfk0crslx3wgcsd836p47nk3pnapzw0cqvv";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+
   nativeBuildInputs = [ unzip dos2unix msbuild ];
 
   patches = [
diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index ad875b198743..749da2a5fd85 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , zlib
 , openssl
+, dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -18,6 +19,7 @@ buildDotnetModule rec {
 
   selfContainedBuild = true;
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   projectFile = "UI.Console/UI.Console.csproj";
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/by-name/vr/vrcadvert/package.nix b/pkgs/by-name/vr/vrcadvert/package.nix
index 79a07252a077..006f5f7cb97f 100644
--- a/pkgs/by-name/vr/vrcadvert/package.nix
+++ b/pkgs/by-name/vr/vrcadvert/package.nix
@@ -1,5 +1,6 @@
 {
   buildDotnetModule,
+  dotnetCorePackages,
   fetchFromGitHub,
   lib,
 }:
@@ -15,6 +16,8 @@ buildDotnetModule rec {
     hash = "sha256-noIu5LV0yva94Kmdr39zb0kKXDaIrQ8DIplCj3aTIbQ=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+
   nugetDeps = ./deps.nix;
 
   executables = [ "VrcAdvert" ];
diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 765db395d0bc..ef97c0e1c477 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -5,7 +5,7 @@
   pytestCheckHook,
   pycparser,
   psutil,
-  dotnet-sdk,
+  dotnet-sdk_6,
   buildDotnetModule,
   clr-loader,
   setuptools,
@@ -44,7 +44,7 @@ buildPythonPackage {
 
   nativeBuildInputs = [
     setuptools
-    dotnet-sdk
+    dotnet-sdk_6
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
index 702b4aa67930..0742d31895ec 100644
--- a/pkgs/tools/X11/opentabletdriver/default.nix
+++ b/pkgs/tools/X11/opentabletdriver/default.nix
@@ -14,6 +14,7 @@
 , wrapGAppsHook3
 , jq
 , coreutils
+, dotnetCorePackages
 }:
 
 buildDotnetModule rec {
@@ -33,6 +34,7 @@ buildDotnetModule rec {
 
   dotnetInstallFlags = [ "--framework=net6.0" ];
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   projectFile = [ "OpenTabletDriver.Console" "OpenTabletDriver.Daemon" "OpenTabletDriver.UX.Gtk" ];
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/tools/games/scarab/default.nix b/pkgs/tools/games/scarab/default.nix
index 844d38ed0063..62cd0f2b4c4a 100644
--- a/pkgs/tools/games/scarab/default.nix
+++ b/pkgs/tools/games/scarab/default.nix
@@ -6,6 +6,7 @@
   copyDesktopItems,
   icoutils,
   makeDesktopItem,
+  dotnetCorePackages,
 }:
 
 buildDotnetModule rec {
@@ -19,6 +20,7 @@ buildDotnetModule rec {
     sha256 = "sha256-z1hmMrfeoYyjVEPPjWvUfKUKsOS7UsocSWMYrFY+/kI=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   nugetDeps = ./deps.nix;
   projectFile = "Scarab/Scarab.csproj";
   testProjectFile = "Scarab.Tests/Scarab.Tests.csproj";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72efd4956d65..d3f60569a9d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -431,9 +431,9 @@ with pkgs;
   dotnet-aspnetcore_7 = dotnetCorePackages.aspnetcore_7_0;
   dotnet-aspnetcore_8 = dotnetCorePackages.aspnetcore_8_0;
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_6_0;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnetCorePackages.runtime_8_0;
+  dotnet-aspnetcore = dotnetCorePackages.aspnetcore_8_0;
 
   inherit (dotnetCorePackages) buildDotnetModule buildDotnetGlobalTool mkNugetSource mkNugetDeps;
 
