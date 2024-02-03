From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dotnet reorg phase 2 - aliases not required
Date: Sat, 03 Feb 2024 19:36:24 +0000
Message-ID: <286134.patch.319bc14b1b61@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134/commits/319bc14b1b61d39940b8fc5e6bf6d8c456260e3c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/famistudio/default.nix |  6 +--
 .../audio/galaxy-buds-client/default.nix      |  4 +-
 pkgs/applications/audio/openutau/default.nix  |  8 +--
 pkgs/applications/audio/tone/default.nix      |  5 +-
 .../blockchains/btcpayserver/default.nix      |  8 ++-
 .../blockchains/nbxplorer/default.nix         |  8 ++-
 .../blockchains/wasabibackend/default.nix     |  8 ++-
 .../editors/jetbrains/default.nix             |  4 +-
 pkgs/applications/finance/denaro/default.nix  |  8 +--
 pkgs/applications/graphics/pinta/default.nix  |  8 +--
 .../misc/ArchiSteamFarm/default.nix           |  8 ++-
 .../misc/avalonia-ilspy/default.nix           |  8 +--
 .../science/logic/dafny/default.nix           |  4 +-
 .../science/logic/formula/default.nix         |  6 +--
 .../git-credential-manager/default.nix        |  7 +--
 .../build-dotnet-global-tool/default.nix      |  6 +--
 .../dotnet/build-dotnet-module/default.nix    |  8 +--
 .../dotnet/nuget-to-nix/default.nix           |  4 +-
 pkgs/build-support/writers/scripts.nix        |  2 +-
 pkgs/by-name/bo/boogie/package.nix            |  5 +-
 pkgs/by-name/ca/cavalier/package.nix          |  8 +--
 pkgs/by-name/ce/celeste64/package.nix         |  7 +--
 pkgs/by-name/cs/csharpier/package.nix         |  4 +-
 pkgs/by-name/cs/csharprepl/package.nix        |  7 +--
 pkgs/by-name/dy/dyalog/package.nix            |  4 +-
 pkgs/by-name/fa/fantomas/package.nix          |  4 +-
 pkgs/by-name/li/libation/package.nix          |  8 +--
 pkgs/by-name/lu/lubelogger/package.nix        |  7 ++-
 pkgs/by-name/na/naps2/package.nix             | 11 ++--
 pkgs/by-name/pa/parabolic/package.nix         |  7 +--
 pkgs/by-name/pu/pupdate/package.nix           |  7 +--
 pkgs/by-name/ro/roslyn-ls/package.nix         | 11 ++--
 pkgs/by-name/ry/ryujinx/package.nix           |  8 +--
 pkgs/by-name/to/torrentstream/package.nix     |  8 ++-
 .../compilers/dotnet/combine-packages.nix     |  5 +-
 pkgs/development/compilers/dotnet/default.nix | 54 +++++++++++++------
 .../compilers/inklecate/default.nix           |  8 +--
 pkgs/development/compilers/roslyn/default.nix |  7 +--
 .../python-modules/clr-loader/default.nix     |  7 ++-
 .../python-modules/pythonnet/default.nix      |  7 ++-
 .../azure-functions-core-tools/default.nix    |  7 ++-
 .../tools/build-managers/msbuild/default.nix  |  4 +-
 .../github-runner/default.nix                 |  9 ++--
 pkgs/development/tools/fable/default.nix      |  4 +-
 .../tools/fsautocomplete/default.nix          | 10 ++--
 .../tools/godot/3/mono/default.nix            |  4 +-
 pkgs/development/tools/ilspycmd/default.nix   |  8 +--
 .../language-servers/csharp-ls/default.nix    | 12 ++---
 pkgs/development/tools/marksman/default.nix   |  9 +---
 .../tools/misc/netcoredbg/default.nix         | 14 ++---
 .../tools/omnisharp-roslyn/default.nix        | 24 ++++-----
 pkgs/games/BeatSaberModManager/default.nix    | 17 ++----
 pkgs/games/openra/build-engine.nix            |  9 ++--
 pkgs/games/osu-lazer/default.nix              |  8 +--
 .../space-station-14-launcher.nix             | 13 +++--
 pkgs/games/vintagestory/default.nix           |  8 +--
 pkgs/games/xivlauncher/default.nix            |  4 +-
 pkgs/servers/bililiverecorder/default.nix     |  7 +--
 pkgs/servers/jackett/default.nix              |  7 ++-
 pkgs/servers/jellyfin/default.nix             |  8 ++-
 pkgs/servers/lidarr/default.nix               |  4 +-
 pkgs/servers/nosql/eventstore/default.nix     |  8 ++-
 pkgs/servers/prowlarr/default.nix             |  4 +-
 pkgs/servers/radarr/default.nix               |  4 +-
 pkgs/servers/readarr/default.nix              |  5 +-
 pkgs/servers/sonarr/default.nix               |  4 +-
 pkgs/servers/web-apps/kavita/default.nix      |  8 ++-
 pkgs/servers/web-apps/slskd/default.nix       |  8 ++-
 .../dotnet/project-references/default.nix     |  9 ++--
 pkgs/tools/X11/opentabletdriver/default.nix   |  4 +-
 pkgs/tools/admin/pbm/default.nix              |  4 +-
 .../discordchatexporter-cli/default.nix       |  7 +--
 pkgs/tools/games/opentracker/default.nix      |  7 +--
 pkgs/tools/games/ps3-disc-dumper/default.nix  |  4 +-
 pkgs/tools/games/scarab/default.nix           |  4 +-
 pkgs/tools/misc/depotdownloader/default.nix   |  4 +-
 pkgs/tools/misc/pre-commit/default.nix        |  6 +--
 .../networking/mqttmultimeter/default.nix     | 21 +++-----
 pkgs/tools/security/certdump/default.nix      |  8 ++-
 pkgs/tools/security/networkminer/default.nix  |  4 +-
 pkgs/top-level/all-packages.nix               | 18 +++++--
 pkgs/top-level/dotnet-packages.nix            |  1 -
 82 files changed, 278 insertions(+), 368 deletions(-)

diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
index 9951f0ccfb07..744b4c991791 100644
--- a/pkgs/applications/audio/famistudio/default.nix
+++ b/pkgs/applications/audio/famistudio/default.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchzip
 , autoPatchelfHook
-, dotnet-runtime
+, dotnet_6
 , ffmpeg
 , libglvnd
 , makeWrapper
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    dotnet-runtime
+    dotnet_6.runtime
     ffmpeg
     libglvnd
     openal
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/{bin,lib/famistudio}
     mv * $out/lib/famistudio
 
-    makeWrapper ${lib.getExe dotnet-runtime} $out/bin/famistudio \
+    makeWrapper ${lib.getExe dotnet_6.runtime} $out/bin/famistudio \
       --add-flags $out/lib/famistudio/FamiStudio.dll \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]} \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
diff --git a/pkgs/applications/audio/galaxy-buds-client/default.nix b/pkgs/applications/audio/galaxy-buds-client/default.nix
index 15125358e464..6c2e1a669819 100644
--- a/pkgs/applications/audio/galaxy-buds-client/default.nix
+++ b/pkgs/applications/audio/galaxy-buds-client/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, buildDotnetModule
+, dotnet_6
 , fetchFromGitHub
 , autoPatchelfHook
 , fontconfig
@@ -11,7 +11,7 @@
 , graphicsmagick
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "galaxy-buds-client";
   version = "4.5.4";
 
diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
index 17105558f2d2..e29d1afe194a 100644
--- a/pkgs/applications/audio/openutau/default.nix
+++ b/pkgs/applications/audio/openutau/default.nix
@@ -1,8 +1,7 @@
 { lib
 , stdenv
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_7
 , dbus
 , fontconfig
 , libICE
@@ -11,7 +10,7 @@
 , portaudio
 }:
 
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "OpenUtau";
   version = "0.1.327";
 
@@ -22,9 +21,6 @@ buildDotnetModule rec {
     hash = "sha256-Bss32Fk4yBEFqaIxT2dfdvWXz09sO6akiitDQBXoSvY=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
-
   projectFile = "OpenUtau.sln";
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/applications/audio/tone/default.nix b/pkgs/applications/audio/tone/default.nix
index dc10439ab0fc..0debb98fe31a 100644
--- a/pkgs/applications/audio/tone/default.nix
+++ b/pkgs/applications/audio/tone/default.nix
@@ -1,6 +1,6 @@
-{ lib, fetchFromGitHub, buildDotnetModule, ffmpeg-full, dotnetCorePackages }:
+{ lib, fetchFromGitHub, ffmpeg-full, dotnet_6 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "tone";
   version = "0.1.5";
 
@@ -19,7 +19,6 @@ buildDotnetModule rec {
     "-p:PublishSingleFile=false"
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
   runtimeDeps = [ ffmpeg-full ];
 
   meta = with lib; {
diff --git a/pkgs/applications/blockchains/btcpayserver/default.nix b/pkgs/applications/blockchains/btcpayserver/default.nix
index a42d94e1f89c..6af00d312aca 100644
--- a/pkgs/applications/blockchains/btcpayserver/default.nix
+++ b/pkgs/applications/blockchains/btcpayserver/default.nix
@@ -1,10 +1,9 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_8
 , altcoinSupport ? false }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "btcpayserver";
   version = "1.12.5";
 
@@ -18,8 +17,7 @@ buildDotnetModule rec {
   projectFile = "BTCPayServer/BTCPayServer.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
+  dotnet-runtime = dotnet_8.aspnetcore;
 
   buildType = if altcoinSupport then "Altcoins-Release" else "Release";
 
diff --git a/pkgs/applications/blockchains/nbxplorer/default.nix b/pkgs/applications/blockchains/nbxplorer/default.nix
index 6a4b164e5f1c..8c3e7dd187c6 100644
--- a/pkgs/applications/blockchains/nbxplorer/default.nix
+++ b/pkgs/applications/blockchains/nbxplorer/default.nix
@@ -1,10 +1,9 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_8
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "nbxplorer";
   version = "2.5.0";
 
@@ -18,8 +17,7 @@ buildDotnetModule rec {
   projectFile = "NBXplorer/NBXplorer.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
+  dotnet-runtime = dotnet_8.aspnetcore;
 
   # macOS has a case-insensitive filesystem, so these two can be the same file
   postFixup = ''
diff --git a/pkgs/applications/blockchains/wasabibackend/default.nix b/pkgs/applications/blockchains/wasabibackend/default.nix
index 79355f3979dc..c719cc1251cf 100644
--- a/pkgs/applications/blockchains/wasabibackend/default.nix
+++ b/pkgs/applications/blockchains/wasabibackend/default.nix
@@ -2,13 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildDotnetModule,
-  dotnetCorePackages,
+  dotnet_7,
   autoPatchelfHook,
   zlib,
   openssl,
 }:
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "wasabibackend";
   version = "2.0.2.1";
 
@@ -22,8 +21,7 @@ buildDotnetModule rec {
   projectFile = "WalletWasabi.Backend/WalletWasabi.Backend.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_7_0;
+  dotnet-runtime = dotnet_7.aspnetcore;
 
   nativeBuildInputs = [autoPatchelfHook];
   buildInputs = [stdenv.cc.cc.lib zlib];
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index e40fa4c68d72..1eccf570f9d7 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -7,7 +7,7 @@
 , zlib
 , python3
 , lldb
-, dotnet-sdk_7
+, dotnet_7
 , maven
 , openssl
 , expat
@@ -202,7 +202,7 @@ rec {
 
           for dir in lib/ReSharperHost/linux-*; do
             rm -rf $dir/dotnet
-            ln -s ${dotnet-sdk_7} $dir/dotnet
+            ln -s ${dotnet_7.sdk} $dir/dotnet
           done
         )
       '';
diff --git a/pkgs/applications/finance/denaro/default.nix b/pkgs/applications/finance/denaro/default.nix
index a64c76df0d2d..cb7faa771e67 100644
--- a/pkgs/applications/finance/denaro/default.nix
+++ b/pkgs/applications/finance/denaro/default.nix
@@ -1,7 +1,6 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_8
 , gtk4
 , libadwaita
 , pkg-config
@@ -12,7 +11,7 @@
 , blueprint-compiler
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "denaro";
   version = "2024.2.0";
 
@@ -23,9 +22,6 @@ buildDotnetModule rec {
     hash = "sha256-fEhwup8SiYvKH2FtzruEFsj8axG5g3YJ917aqc8dn/8=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   projectFile = "NickvisionMoney.GNOME/NickvisionMoney.GNOME.csproj";
   nugetDeps = ./deps.nix;
   executables = "NickvisionMoney.GNOME";
diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index 2f523813a24b..be37523116bb 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -1,6 +1,5 @@
 { lib
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_7
 , fetchFromGitHub
 , glibcLocales
 , gtk3
@@ -8,7 +7,7 @@
 , wrapGAppsHook
 }:
 
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "Pinta";
   version = "2.1.1";
 
@@ -17,9 +16,6 @@ buildDotnetModule rec {
     wrapGAppsHook
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
-
   runtimeDeps = [ gtk3 ];
   buildInputs = runtimeDeps;
 
diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index 13620b254a58..3f9065f93318 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -1,14 +1,13 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_8
 , libkrb5
 , zlib
 , openssl
 , callPackage
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "ArchiSteamFarm";
   # nixpkgs-update: no auto update
   version = "5.5.3.4";
@@ -20,8 +19,7 @@ buildDotnetModule rec {
     hash = "sha256-9ISEIKrAK6UTDM3TPizBRMU+wfiinhnaWmS5CkXpkYo=";
   };
 
-  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnet-runtime = dotnet_8.aspnetcore;
 
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 797a8ffe5c93..dbd91ecfa01e 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -1,8 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_6
 , libX11
 , libICE
 , libSM
@@ -21,7 +20,7 @@
 , autoSignDarwinBinariesHook
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "avalonia-ilspy";
   version = "7.2-rc";
 
@@ -76,9 +75,6 @@ buildDotnetModule rec {
     ln -s $out/bin/ILSpy $out/Applications/ILSpy.app/Contents/MacOS/ILSpy
   '';
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   projectFile = "ILSpy/ILSpy.csproj";
   nugetDeps = ./deps.nix;
   executables = [ "ILSpy" ];
diff --git a/pkgs/applications/science/logic/dafny/default.nix b/pkgs/applications/science/logic/dafny/default.nix
index 5f56d612ab24..4b622014051e 100644
--- a/pkgs/applications/science/logic/dafny/default.nix
+++ b/pkgs/applications/science/logic/dafny/default.nix
@@ -1,12 +1,12 @@
 { lib
-, buildDotnetModule
+, dotnet_6
 , fetchFromGitHub
 , writeScript
 , jdk11
 , z3
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "Dafny";
   version = "4.4.0";
 
diff --git a/pkgs/applications/science/logic/formula/default.nix b/pkgs/applications/science/logic/formula/default.nix
index 20267e6071c5..965c52d1d905 100644
--- a/pkgs/applications/science/logic/formula/default.nix
+++ b/pkgs/applications/science/logic/formula/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, unstableGitUpdater }:
+{ lib, stdenv, fetchFromGitHub, dotnet_6, unstableGitUpdater }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "formula-dotnet";
   version = "2.0";
 
@@ -17,7 +17,7 @@ buildDotnetModule rec {
   postFixup = if stdenv.isLinux then ''
     mv $out/bin/CommandLine $out/bin/formula
   '' else lib.optionalString stdenv.isDarwin ''
-    makeWrapper ${dotnetCorePackages.runtime_6_0}/bin/dotnet $out/bin/formula \
+    makeWrapper ${dotnet_6.runtime}/bin/dotnet $out/bin/formula \
       --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
       --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
   '';
diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
index 54de6b1bcf3a..06f0498792ae 100644
--- a/pkgs/applications/version-management/git-credential-manager/default.nix
+++ b/pkgs/applications/version-management/git-credential-manager/default.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchFromGitHub
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_7
 , libX11
 , libICE
 , libSM
@@ -18,7 +17,7 @@
 }:
 
 assert withLibsecretSupport -> withGuiSupport;
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "git-credential-manager";
   version = "2.4.1";
 
@@ -31,8 +30,6 @@ buildDotnetModule rec {
 
   projectFile = "src/shared/Git-Credential-Manager/Git-Credential-Manager.csproj";
   nugetDeps = ./deps.nix;
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
   dotnetInstallFlags = [ "--framework" "net7.0" ];
   executables = [ "git-credential-manager" ];
 
diff --git a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
index 16cf029ca345..eca0a5f1a747 100644
--- a/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-global-tool/default.nix
@@ -1,4 +1,4 @@
-{ buildDotnetModule, emptyDirectory, mkNugetDeps, dotnet-sdk }:
+{ emptyDirectory, mkNugetDeps, dotnet }:
 
 { pname
 , version
@@ -12,11 +12,11 @@
   # a default of `pname` instead of null, to avoid auto-wrapping everything
 , executables ? pname
   # The dotnet runtime to use, dotnet tools need a full SDK to function
-, dotnet-runtime ? dotnet-sdk
+, dotnet-runtime ? dotnet.runtime
 , ...
 } @ args:
 
-buildDotnetModule (args // {
+dotnet.buildDotnetModule (args // {
   inherit pname version dotnet-runtime executables;
 
   src = emptyDirectory;
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 15a753df0772..4140dc6b9c14 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -6,10 +6,10 @@
 , linkFarmFromDrvs
 , symlinkJoin
 , makeWrapper
+, dotnet
 , dotnetCorePackages
 , mkNugetSource
 , mkNugetDeps
-, nuget-to-nix
 , cacert
 , coreutils
 , runtimeShellPackage
@@ -81,9 +81,9 @@
   # Whether to explicitly enable UseAppHost when building. This is redundant if useDotnetFromEnv is enabledz
 , useAppHost ? true
   # The dotnet SDK to use.
-, dotnet-sdk ? dotnetCorePackages.sdk_6_0
+, dotnet-sdk ? dotnet.sdk
   # The dotnet runtime to use.
-, dotnet-runtime ? dotnetCorePackages.runtime_6_0
+, dotnet-runtime ? dotnet.runtime
   # The dotnet SDK to run tests against. This can differentiate from the SDK compiled against.
 , dotnet-test-sdk ? dotnet-sdk
 , ...
@@ -208,7 +208,7 @@ stdenvNoCC.mkDerivation (args // {
       writeShellScript "fetch-${pname}-deps" ''
         set -euo pipefail
 
-        export PATH="${lib.makeBinPath [ coreutils runtimeShellPackage dotnet-sdk (nuget-to-nix.override { inherit dotnet-sdk; }) ]}"
+        export PATH="${lib.makeBinPath [ coreutils runtimeShellPackage dotnet-sdk (dotnetCorePackages.nuget-to-nix.override { inherit dotnet-sdk; }) ]}"
 
         for arg in "$@"; do
             case "$arg" in
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index 3fdda4ac68d3..5f5716b19444 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -9,7 +9,7 @@
 , curl
 , gnugrep
 , gawk
-, dotnet-sdk
+, dotnet
 }:
 
 runCommandLocal "nuget-to-nix" {
@@ -25,7 +25,7 @@ runCommandLocal "nuget-to-nix" {
       curl
       gnugrep
       gawk
-      dotnet-sdk
+      dotnet.sdk
     ];
   };
 
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 8a23e5dd4a66..350d5853d213 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -421,7 +421,7 @@ rec {
     writePyPy3 "/bin/${name}";
 
 
-  makeFSharpWriter = { dotnet-sdk ? pkgs.dotnet-sdk, fsi-flags ? "", libraries ? _: [] }: nameOrPath:
+  makeFSharpWriter = { dotnet-sdk ? pkgs.dotnet_8.sdk, fsi-flags ? "", libraries ? _: [] }: nameOrPath:
   let
     fname = last (builtins.split "/" nameOrPath);
     path = if strings.hasSuffix ".fsx" nameOrPath then nameOrPath else "${nameOrPath}.fsx";
diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index 495f538726df..f98556a39d39 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -1,6 +1,6 @@
-{ lib, buildDotnetModule, fetchFromGitHub, z3 }:
+{ lib, dotnet_6, fetchFromGitHub, z3 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "Boogie";
   version = "3.1.1";
 
@@ -54,4 +54,3 @@ buildDotnetModule rec {
     platforms = with platforms; (linux ++ darwin);
   };
 }
-
diff --git a/pkgs/by-name/ca/cavalier/package.nix b/pkgs/by-name/ca/cavalier/package.nix
index e563b14379dd..e24aa2ee2a74 100644
--- a/pkgs/by-name/ca/cavalier/package.nix
+++ b/pkgs/by-name/ca/cavalier/package.nix
@@ -1,6 +1,5 @@
 { lib
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_8
 , fetchFromGitHub
 , pkg-config
 , blueprint-compiler
@@ -13,7 +12,7 @@
 , cava
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "cavalier";
   version = "2024.1.0";
 
@@ -24,9 +23,6 @@ buildDotnetModule rec {
     hash = "sha256-SFhEKtYrlnkbLMnxU4Uf4jnFsw0MJHstgZgLLnGC2d8=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   projectFile = "NickvisionCavalier.GNOME/NickvisionCavalier.GNOME.csproj";
   nugetDeps = ./deps.nix;
   executables = "NickvisionCavalier.GNOME";
diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index bcd6356015fe..d509a973cc12 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
-  buildDotnetModule,
-  dotnetCorePackages,
+  dotnet_8,
   fetchFromGitHub,
   makeDesktopItem,
   copyDesktopItems,
@@ -19,7 +18,7 @@
   withSELinux ? false,
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "celeste64";
   version = "1.1.1";
 
@@ -30,8 +29,6 @@ buildDotnetModule rec {
     hash = "sha256-XRAjDYIqYaQYCWNNT7UuLDKDBgq3vqxtCzay7pGICtA=";
   };
   projectFile = "Celeste64.csproj";
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
   nugetDeps = ./deps.nix;
   strictDeps = true;
   executables = [ "Celeste64" ];
diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index cfebb97f03ad..9cfdb794c022 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -1,6 +1,6 @@
-{ buildDotnetGlobalTool, lib }:
+{ dotnet_6, lib }:
 
-buildDotnetGlobalTool {
+dotnet_6.buildDotnetGlobalTool {
   pname = "csharpier";
   version = "0.27.2";
   executables = "dotnet-csharpier";
diff --git a/pkgs/by-name/cs/csharprepl/package.nix b/pkgs/by-name/cs/csharprepl/package.nix
index d6fccd57ea61..3b20f1dd54b0 100644
--- a/pkgs/by-name/cs/csharprepl/package.nix
+++ b/pkgs/by-name/cs/csharprepl/package.nix
@@ -1,13 +1,10 @@
-{ buildDotnetGlobalTool, dotnetCorePackages, lib }:
+{ buildDotnetGlobalTool, dotnet_8, lib }:
 
-buildDotnetGlobalTool {
+dotnet_8.buildDotnetGlobalTool {
   pname = "csharprepl";
   nugetName = "CSharpRepl";
   version = "0.6.6";
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   nugetSha256 = "sha256-VkZGnfD8p6oAJ7i9tlfwJfmKfZBHJU7Wdq+K4YjPoRs=";
 
   meta = with lib; {
diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index c8786d5d6baa..0344b584918d 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -16,7 +16,7 @@
 , glib
 , ncurses5
 
-, dotnet-sdk_6
+, dotnet_6
 , dotnetSupport ? false
 
 , alsa-lib
@@ -61,7 +61,7 @@ let
   ]
   ++ lib.optionals dotnetSupport [
     # needs to be set to run .NET Bridge
-    "--set DOTNET_ROOT ${dotnet-sdk_6}"
+    "--set DOTNET_ROOT ${dotnet_6.sdk}"
     # .NET Bridge files are runtime dependencies, but cannot be patchelf'd
     "--prefix LD_LIBRARY_PATH : ${dyalogHome}"
   ]
diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
index b0e3677a9230..7cf972602ca2 100644
--- a/pkgs/by-name/fa/fantomas/package.nix
+++ b/pkgs/by-name/fa/fantomas/package.nix
@@ -1,6 +1,6 @@
-{ buildDotnetGlobalTool, lib }:
+{ dotnet_6, lib }:
 
-buildDotnetGlobalTool {
+dotnet_6.buildDotnetGlobalTool {
   pname = "fantomas";
   version = "6.2.3";
 
diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 5a54f2d30a82..1a5bf11675a9 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -1,8 +1,7 @@
 { lib
 , stdenv
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_8
 , wrapGAppsHook
 
 , libX11
@@ -17,7 +16,7 @@
 , gtk3
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "libation";
   version = "11.3.1";
 
@@ -30,9 +29,6 @@ buildDotnetModule rec {
 
   sourceRoot = "${src.name}/Source";
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   nugetDeps = ./deps.nix;
 
   dotnetFlags = [ "-p:PublishReadyToRun=false" ];
diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 4b1af375edb1..e02ec5731fce 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -1,10 +1,10 @@
 { lib
 , buildDotnetModule
-, dotnetCorePackages
+, dotnet_8
 , fetchFromGitHub
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "lubelogger";
   version = "1.2.5";
 
@@ -18,8 +18,7 @@ buildDotnetModule rec {
   projectFile = "CarCareTracker.sln";
   nugetDeps = ./deps.nix; # File generated with `nix-build -A package.passthru.fetch-deps`.
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
+  dotnet-runtime = dotnet_8.aspnetcore;
 
   makeWrapperArgs = [
     "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelogger"
diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index e1d99e8070f9..9434ae72679e 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -1,6 +1,6 @@
 { lib
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_8
+, dotnet_6
 , fetchFromGitHub
 , gtk3
 , gdk-pixbuf
@@ -9,7 +9,10 @@
 , libnotify
 }:
 
-buildDotnetModule rec {
+let
+  dotnet = dotnet_8.withExtraSDKs [ dotnet_6.sdk ];
+
+in dotnet.buildDotnetModule rec {
   pname = "naps2";
   version = "7.3.0";
 
@@ -25,8 +28,6 @@ buildDotnetModule rec {
 
   executables = [ "naps2" ];
 
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_8_0 ];
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
   selfContainedBuild = true;
   runtimeDeps = [
     gtk3
diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
index b386b09dd40a..7c18af9ca360 100644
--- a/pkgs/by-name/pa/parabolic/package.nix
+++ b/pkgs/by-name/pa/parabolic/package.nix
@@ -1,7 +1,6 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_8
 , gtk4
 , libadwaita
 , pkg-config
@@ -14,7 +13,7 @@
 , ffmpeg
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "parabolic";
   version = "2023.12.0";
 
@@ -26,8 +25,6 @@ buildDotnetModule rec {
     fetchSubmodules = true;
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
   pythonEnv = python3.withPackages(ps: with ps; [ yt-dlp ]);
 
   projectFile = "NickvisionTubeConverter.GNOME/NickvisionTubeConverter.GNOME.csproj";
diff --git a/pkgs/by-name/pu/pupdate/package.nix b/pkgs/by-name/pu/pupdate/package.nix
index 54a979fa6bb1..b8cbc6f802b3 100644
--- a/pkgs/by-name/pu/pupdate/package.nix
+++ b/pkgs/by-name/pu/pupdate/package.nix
@@ -2,7 +2,7 @@
 , stdenv
 , lib
 , fetchFromGitHub
-, buildDotnetModule
+, dotnet_6
 , dotnetCorePackages
 , openssl
 , zlib
@@ -10,7 +10,7 @@
 , nix-update-script
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "pupdate";
   version = "3.2.1";
 
@@ -46,9 +46,6 @@ buildDotnetModule rec {
     "-p:PackageRuntime=${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}"
   ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   passthru = {
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index d5b67bfc0342..81c8c5303c27 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -1,15 +1,16 @@
-{ lib, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, stdenvNoCC, testers, roslyn-ls, jq }:
+{ lib, fetchFromGitHub, buildDotnetModule, dotnet_8, dotnet_7, dotnet_6, dotnetCorePackages, stdenvNoCC, testers, roslyn-ls, jq }:
 let
   pname = "roslyn-ls";
   # see https://github.com/dotnet/roslyn/blob/main/eng/targets/TargetFrameworks.props
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 ];
+  dotnet = dotnet_8.withExtraSDKs [ dotnet_6.sdk dotnet_7.sdk ];
   # need sdk on runtime as well
-  dotnet-runtime = dotnetCorePackages.sdk_8_0;
 
   project = "Microsoft.CodeAnalysis.LanguageServer";
 in
-buildDotnetModule rec {
-  inherit pname dotnet-sdk dotnet-runtime;
+dotnet.buildDotnetModule rec {
+  inherit pname;
+
+  dotnet-runtime = dotnet_8.sdk;
 
   vsVersion = "2.17.7";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/ry/ryujinx/package.nix b/pkgs/by-name/ry/ryujinx/package.nix
index 2ff0df5f6080..2fb6e38c41f3 100644
--- a/pkgs/by-name/ry/ryujinx/package.nix
+++ b/pkgs/by-name/ry/ryujinx/package.nix
@@ -1,6 +1,5 @@
 { lib
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_8
 , fetchFromGitHub
 , libX11
 , libgdiplus
@@ -23,7 +22,7 @@
 , SDL2_mixer
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "ryujinx";
   version = "1.1.1217"; # Based off of the official github actions builds: https://github.com/Ryujinx/Ryujinx/actions/workflows/release.yml
 
@@ -34,9 +33,6 @@ buildDotnetModule rec {
     sha256 = "00qvwhl18f09lgs94b66kzxyf0pbhwdkcyrsc7vjyv5dl88f5120";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   nugetDeps = ./deps.nix;
 
   runtimeDeps = [
diff --git a/pkgs/by-name/to/torrentstream/package.nix b/pkgs/by-name/to/torrentstream/package.nix
index 44a92c7d850a..f5c2edeab53c 100644
--- a/pkgs/by-name/to/torrentstream/package.nix
+++ b/pkgs/by-name/to/torrentstream/package.nix
@@ -1,11 +1,10 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_7
 , fetchpatch
 }:
 
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "torrentstream";
   version = "1.0.1.6";
 
@@ -20,8 +19,7 @@ buildDotnetModule rec {
 
   projectFile = "TorrentStream.sln";
   nugetDeps = ./deps.nix;
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_7_0;
+  dotnet-runtime = dotnet_7.aspnetcore;
   executables = [ "TorrentStream" ];
 
   patches = [
diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index eaae0db2fc02..66f139639ee1 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -9,8 +9,9 @@ let cli = builtins.head dotnetPackages;
 in
 assert lib.assertMsg ((builtins.length dotnetPackages) > 0)
     ''You must include at least one package, e.g
-      `with dotnetCorePackages; combinePackages [
-          sdk_6_0 aspnetcore_7_0
+      `combinePackages [
+          dotnet_6.sdk
+          dotnet_7.sdk
        ];`'' ;
   buildEnv {
     name = "dotnet-core-combined";
diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
index 1956188c502a..9596fcd566d2 100644
--- a/pkgs/development/compilers/dotnet/default.nix
+++ b/pkgs/development/compilers/dotnet/default.nix
@@ -1,11 +1,15 @@
 /*
-How to combine packages for use in development:
-dotnetCombined = with dotnetCorePackages; combinePackages [ sdk_6_0 aspnetcore_7_0 ];
-
 Hashes and urls are retrieved from:
 https://dotnet.microsoft.com/download/dotnet
 */
-{ lib, config, callPackage, recurseIntoAttrs }:
+{ lib
+, config
+, callPackage
+, buildDotnetModule
+, buildDotnetGlobalTool
+, nuget-to-nix
+, recurseIntoAttrs
+}:
 let
   buildDotnet = attrs: callPackage (import ./build-dotnet.nix attrs) {};
   buildAttrs = {
@@ -23,23 +27,41 @@ let
     "i686-windows" = "win-x86";
   };
 
-  # Convert a "stdenv.hostPlatform.system" to a dotnet RID
-  systemToDotnetRid = system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
+  combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};
+
+  makeDotnet = args:
+    let self =
+      lib.makeOverridable ({ sdk, runtime, aspnetcore, ...}@pkgs:
+        recurseIntoAttrs (
+          pkgs // {
+            buildDotnetModule = buildDotnetModule.override { dotnet = self; };
+            buildDotnetGlobalTool = buildDotnetGlobalTool.override { dotnet = self; };
+            nuget-to-nix = nuget-to-nix.override { dotnet = self; };
+
+            withExtraSDKs = sdks: self.override {
+              sdk = combinePackages (lib.singleton sdk ++ sdks);
+            };
+          })) args;
+    in self;
 
   pkgs = rec {
-    inherit systemToDotnetRid;
+    # Convert a "stdenv.hostPlatform.system" to a dotnet RID
+    systemToDotnetRid = system: runtimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
 
-    combinePackages = attrs: callPackage (import ./combine-packages.nix attrs) {};
+    inherit combinePackages;
 
     ## Files in versions/ are generated automatically by update.sh ##
-    dotnet_6-bin = import ./versions/6.0.nix buildAttrs;
-    dotnet_7-bin = import ./versions/7.0.nix buildAttrs;
-    dotnet_8-bin = import ./versions/8.0.nix buildAttrs;
-    dotnet_8_0_102-bin = import ./versions/8.0.102.nix buildAttrs;
-    dotnet_9-bin = import ./versions/9.0.nix buildAttrs;
-
-    dotnet_8 = recurseIntoAttrs (callPackage ./8 { bootstrapSdk = dotnet_8_0_102-bin.sdk; });
-    dotnet_9 = recurseIntoAttrs (callPackage ./9 {});
+    dotnet_6-bin = makeDotnet (import ./versions/6.0.nix buildAttrs);
+    dotnet_7-bin = makeDotnet (import ./versions/7.0.nix buildAttrs);
+    dotnet_8-bin = makeDotnet (import ./versions/8.0.nix buildAttrs);
+    dotnet_8_0_102-bin = makeDotnet (import ./versions/8.0.102.nix buildAttrs);
+    dotnet_9-bin = makeDotnet (import ./versions/9.0.nix buildAttrs);
+
+    # We don't have source-builds of 6/7
+    dotnet_6 = dotnet_6-bin;
+    dotnet_7 = dotnet_7-bin;
+    dotnet_8 = makeDotnet (callPackage ./8 { bootstrapSdk = dotnet_8_0_102-bin.sdk; });
+    dotnet_9 = makeDotnet (callPackage ./9 {});
   };
 
 in
diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
index ac32e2954937..6f6ce0748096 100644
--- a/pkgs/development/compilers/inklecate/default.nix
+++ b/pkgs/development/compilers/inklecate/default.nix
@@ -1,12 +1,11 @@
 { lib
 , stdenv
 , autoPatchelfHook
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_6
 , fetchFromGitHub
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "inklecate";
   version = "1.1.1";
 
@@ -24,9 +23,6 @@ buildDotnetModule rec {
   nugetDeps = ./deps.nix;
   executables = [ "inklecate" ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   meta = with lib; {
     description = "Compiler for ink, inkle's scripting language";
     longDescription = ''
diff --git a/pkgs/development/compilers/roslyn/default.nix b/pkgs/development/compilers/roslyn/default.nix
index 6ab2799f46c4..0ab9f2b9d74e 100644
--- a/pkgs/development/compilers/roslyn/default.nix
+++ b/pkgs/development/compilers/roslyn/default.nix
@@ -1,12 +1,11 @@
 { lib
 , fetchFromGitHub
 , mono
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_6
 , unzip
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "roslyn";
   version = "4.2.0";
 
@@ -17,8 +16,6 @@ buildDotnetModule rec {
     hash = "sha256-4iXabFp0LqJ8TXOrqeD+oTAocg6ZTIfijfX3s3fMJuI=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-
   projectFile = [ "src/NuGet/Microsoft.Net.Compilers.Toolset/Microsoft.Net.Compilers.Toolset.Package.csproj" ];
 
   nugetDeps = ./deps.nix;
diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index c0122a0d3d9d..a2e1626f8867 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -2,11 +2,10 @@
 , fetchPypi
 , buildPythonPackage
 , pytestCheckHook
-, dotnetCorePackages
+, dotnet_6
 , setuptools
 , setuptools-scm
 , wheel
-, buildDotnetModule
 , cffi
 }:
 
@@ -21,7 +20,7 @@ let
 
   # This buildDotnetModule is used only to get nuget sources, the actual
   # build is done in `buildPythonPackage` below.
-  dotnet-build = buildDotnetModule {
+  dotnet-build = dotnet_6.buildDotnetModule {
     inherit pname version src;
     projectFile = [ "netfx_loader/ClrLoader.csproj" "example/example.csproj" ];
     nugetDeps = ./deps.nix;
@@ -36,7 +35,7 @@ buildPythonPackage {
     setuptools
     setuptools-scm
     wheel
-    dotnetCorePackages.sdk_6_0
+    dotnet_6.sdk
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index 5a2272c668c3..4fde57f65e76 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -4,8 +4,7 @@
 , pytestCheckHook
 , pycparser
 , psutil
-, dotnet-sdk
-, buildDotnetModule
+, dotnet_6
 , clr-loader
 , setuptools
 }:
@@ -21,7 +20,7 @@ let
 
   # This buildDotnetModule is used only to get nuget sources, the actual
   # build is done in `buildPythonPackage` below.
-  dotnet-build = buildDotnetModule {
+  dotnet-build = dotnet_6.buildDotnetModule {
     inherit pname version src;
     nugetDeps = ./deps.nix;
   };
@@ -38,7 +37,7 @@ buildPythonPackage {
 
   nativeBuildInputs = [
     setuptools
-    dotnet-sdk
+    dotnet_6.sdk
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index 288bcecd3b8d..6fc3a7913ab1 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -2,9 +2,8 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
-  buildDotnetModule,
   buildGoModule,
-  dotnetCorePackages,
+  dotnet_6,
 }:
 let
   version = "4.0.5455";
@@ -21,11 +20,11 @@ let
     vendorHash = null;
   };
 in
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "azure-functions-core-tools";
   inherit src version;
 
-  dotnet-runtime = dotnetCorePackages.sdk_6_0;
+  dotnet-runtime = dotnet_6.sdk;
   nugetDeps = ./deps.nix;
   useDotnetFromEnv = true;
   executables = [ "func" ];
diff --git a/pkgs/development/tools/build-managers/msbuild/default.nix b/pkgs/development/tools/build-managers/msbuild/default.nix
index 1b561470af79..c038fb1f8dc6 100644
--- a/pkgs/development/tools/build-managers/msbuild/default.nix
+++ b/pkgs/development/tools/build-managers/msbuild/default.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, fetchurl, fetchpatch, makeWrapper, glibcLocales, mono, nuget, unzip, dotnetCorePackages, writeText, roslyn }:
+{ lib, stdenv, fetchurl, fetchpatch, makeWrapper, glibcLocales, mono, nuget, unzip, dotnet_6, writeText, roslyn }:
 
 let
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-sdk = dotnet_6.sdk;
 
   xplat = fetchurl {
     url = "https://github.com/mono/msbuild/releases/download/v16.9.0/mono_msbuild_6.12.0.137.zip";
diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index fced7e79a689..1cadccd4a87f 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -1,6 +1,6 @@
 { autoPatchelfHook
 , autoSignDarwinBinariesHook
-, buildDotnetModule
+, dotnet_6
 , dotnetCorePackages
 , fetchFromGitHub
 , fetchpatch
@@ -21,7 +21,7 @@
 # Node.js runtimes supported by upstream
 assert builtins.all (x: builtins.elem x [ "node20" ]) nodeRuntimes;
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "github-runner";
   version = "2.314.1";
 
@@ -122,9 +122,6 @@ buildDotnetModule rec {
 
   buildInputs = [ stdenv.cc.cc.lib ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   dotnetFlags = [ "-p:PackageRuntime=${dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system}" ];
 
   # As given here: https://github.com/actions/runner/blob/0befa62/src/dir.proj#L33-L41
@@ -236,7 +233,7 @@ buildDotnetModule rec {
   '' + lib.optionalString stdenv.isLinux ''
     substituteInPlace $out/lib/github-runner/config.sh \
       --replace 'command -v ldd' 'command -v ${glibc.bin}/bin/ldd' \
-      --replace 'ldd ./bin' '${glibc.bin}/bin/ldd ${dotnet-runtime}/shared/Microsoft.NETCore.App/${dotnet-runtime.version}/' \
+      --replace 'ldd ./bin' '${glibc.bin}/bin/ldd ${dotnet_6.runtime}/shared/Microsoft.NETCore.App/${dotnet_6.runtime.version}/' \
       --replace '/sbin/ldconfig' '${glibc.bin}/bin/ldconfig'
   '' + ''
     # Remove uneeded copy for run-helper template
diff --git a/pkgs/development/tools/fable/default.nix b/pkgs/development/tools/fable/default.nix
index 28eda474ce32..a5c9c5e1f18d 100644
--- a/pkgs/development/tools/fable/default.nix
+++ b/pkgs/development/tools/fable/default.nix
@@ -1,6 +1,6 @@
-{ buildDotnetGlobalTool, lib }:
+{ dotnet_6, lib }:
 
-buildDotnetGlobalTool {
+dotnet_6.buildDotnetGlobalTool {
   pname = "fable";
   version = "4.13.0";
 
diff --git a/pkgs/development/tools/fsautocomplete/default.nix b/pkgs/development/tools/fsautocomplete/default.nix
index a1e846f482f8..e062a08a864d 100644
--- a/pkgs/development/tools/fsautocomplete/default.nix
+++ b/pkgs/development/tools/fsautocomplete/default.nix
@@ -1,6 +1,9 @@
-{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages }:
+{ lib, fetchFromGitHub, dotnet_7, dotnet_6 }:
 
-buildDotnetModule rec {
+let
+  dotnet = dotnet_7.withExtraSDKs [ dotnet_6.sdk ];
+
+in dotnet.buildDotnetModule rec {
   pname = "fsautocomplete";
   version = "0.69.0";
 
@@ -20,8 +23,7 @@ buildDotnetModule rec {
       --replace TargetFrameworks TargetFramework \
   '';
 
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 ];
-  dotnet-runtime = dotnetCorePackages.sdk_7_0;
+  dotnet-runtime = dotnet_7.sdk;
 
   projectFile = "src/FsAutoComplete/FsAutoComplete.fsproj";
   executables = [ "fsautocomplete" ];
diff --git a/pkgs/development/tools/godot/3/mono/default.nix b/pkgs/development/tools/godot/3/mono/default.nix
index 22e95fb0e51a..f3877a2a136f 100644
--- a/pkgs/development/tools/godot/3/mono/default.nix
+++ b/pkgs/development/tools/godot/3/mono/default.nix
@@ -3,7 +3,7 @@
 , mkNugetDeps
 , mkNugetSource
 , mono
-, dotnet-sdk
+, dotnet_6
 , writeText
 }:
 
@@ -12,7 +12,7 @@ godot3.overrideAttrs (self: base: {
 
   godotBuildDescription = "mono build";
 
-  nativeBuildInputs = base.nativeBuildInputs ++ [ mono dotnet-sdk ];
+  nativeBuildInputs = base.nativeBuildInputs ++ [ mono dotnet_6.sdk ];
 
   glue = callPackage ./glue.nix {};
 
diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
index 265a17f224d9..ea55cc4622b2 100644
--- a/pkgs/development/tools/ilspycmd/default.nix
+++ b/pkgs/development/tools/ilspycmd/default.nix
@@ -1,13 +1,12 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_6
 , powershell
 , autoSignDarwinBinariesHook
 , glibcLocales
 }:
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "ilspycmd";
   version = "8.0";
 
@@ -26,9 +25,6 @@ buildDotnetModule rec {
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
   env.LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   projectFile = "ICSharpCode.ILSpyCmd/ICSharpCode.ILSpyCmd.csproj";
   nugetDeps = ./deps.nix;
 
diff --git a/pkgs/development/tools/language-servers/csharp-ls/default.nix b/pkgs/development/tools/language-servers/csharp-ls/default.nix
index f3c412232136..309336270837 100644
--- a/pkgs/development/tools/language-servers/csharp-ls/default.nix
+++ b/pkgs/development/tools/language-servers/csharp-ls/default.nix
@@ -1,19 +1,13 @@
 { lib
-, buildDotnetGlobalTool
-, dotnetCorePackages
+, dotnet_8
 }:
-let
-  inherit (dotnetCorePackages) sdk_8_0;
-in
-
-buildDotnetGlobalTool rec {
+dotnet_8.buildDotnetGlobalTool rec {
   pname = "csharp-ls";
   version = "0.11.0";
 
   nugetSha256 = "sha256-zB8uJqlf8kL8jh3WNsPQF7EJpONqi23co3O/iBzfEoU=";
 
-  dotnet-sdk = sdk_8_0;
-  dotnet-runtime = sdk_8_0;
+  dotnet-runtime = dotnet_8.sdk;
 
   meta = with lib; {
     description = "Roslyn-based LSP language server for C#";
diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
index 0cc85cf91bc7..678ac9dd3dd1 100644
--- a/pkgs/development/tools/marksman/default.nix
+++ b/pkgs/development/tools/marksman/default.nix
@@ -1,12 +1,11 @@
 { lib
 , fetchFromGitHub
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_8
 , marksman
 , testers
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "marksman";
   version = "2023-12-09";
 
@@ -25,9 +24,6 @@ buildDotnetModule rec {
 
   nugetDeps = ./deps.nix;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   postInstall = ''
     install -m 644 -D -t "$out/share/doc/${pname}" LICENSE
   '';
@@ -53,7 +49,6 @@ buildDotnetModule rec {
     homepage = "https://github.com/artempyanykh/marksman";
     license = licenses.mit;
     maintainers = with maintainers; [ stasjok plusgut ];
-    platforms = dotnet-sdk.meta.platforms;
     mainProgram = "marksman";
   };
 }
diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
index 180692e9932f..e952699e47d2 100644
--- a/pkgs/development/tools/misc/netcoredbg/default.nix
+++ b/pkgs/development/tools/misc/netcoredbg/default.nix
@@ -1,4 +1,4 @@
-{ lib, clangStdenv, stdenv, cmake, autoPatchelfHook, fetchFromGitHub, dotnetCorePackages, buildDotnetModule, netcoredbg, testers }:
+{ lib, clangStdenv, stdenv, cmake, autoPatchelfHook, fetchFromGitHub, dotnet_6, dotnet_7, netcoredbg, testers }:
 let
   pname = "netcoredbg";
   build = "1018";
@@ -14,8 +14,6 @@ let
     sha256 = "sha256-n7ySUTB4XOXxeeVomySdZIYepdp0PNNGW9pU/2wwVGM=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = pname;
@@ -26,7 +24,7 @@ let
   unmanaged = clangStdenv.mkDerivation {
     inherit src pname version;
 
-    nativeBuildInputs = [ cmake dotnet-sdk ];
+    nativeBuildInputs = [ cmake dotnet_7.sdk ];
 
     hardeningDisable = [ "strictoverflow" ];
 
@@ -36,13 +34,15 @@ let
 
     cmakeFlags = [
       "-DCORECLR_DIR=${coreclr-src}/src/coreclr"
-      "-DDOTNET_DIR=${dotnet-sdk}"
+      "-DDOTNET_DIR=${dotnet_7.sdk}"
       "-DBUILD_MANAGED=0"
     ];
   };
 
-  managed = buildDotnetModule {
-    inherit pname version src dotnet-sdk;
+  managed = dotnet_7.buildDotnetModule {
+    inherit pname version src;
+
+    dotnet-runtime = dotnet_6.runtime;
 
     projectFile = "src/managed/ManagedPart.csproj";
     nugetDeps = ./deps.nix;
diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
index 2441df861d59..343e78472f67 100644
--- a/pkgs/development/tools/omnisharp-roslyn/default.nix
+++ b/pkgs/development/tools/omnisharp-roslyn/default.nix
@@ -1,5 +1,6 @@
-{ buildDotnetModule
-, dotnetCorePackages
+{ dotnet_6
+, dotnet_7
+, dotnet_8
 , fetchFromGitHub
 , lib
 , stdenv
@@ -7,9 +8,9 @@
 , expect
 }:
 let
-  inherit (dotnetCorePackages) sdk_8_0 runtime_6_0;
-in
-let finalPackage = buildDotnetModule rec {
+  dotnet = dotnet_8.withExtraSDKs [ dotnet_6.sdk ];
+  finalPackage = dotnet.buildDotnetModule rec {
+
   pname = "omnisharp-roslyn";
   version = "1.39.11";
 
@@ -23,8 +24,7 @@ let finalPackage = buildDotnetModule rec {
   projectFile = "src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_8_0 ];
-  dotnet-runtime = sdk_8_0;
+  dotnet-runtime = dotnet_8.sdk;
 
   dotnetInstallFlags = [ "--framework net6.0" ];
   dotnetBuildFlags = [ "--framework net6.0" "--no-self-contained" ];
@@ -34,7 +34,7 @@ let finalPackage = buildDotnetModule rec {
     "-property:AssemblyVersion=${version}.0"
     "-property:FileVersion=${version}.0"
     "-property:InformationalVersion=${version}"
-    "-property:RuntimeFrameworkVersion=${runtime_6_0.version}"
+    "-property:RuntimeFrameworkVersion=${dotnet_6.runtime.version}"
     "-property:RollForward=LatestMajor"
   ];
 
@@ -62,7 +62,7 @@ let finalPackage = buildDotnetModule rec {
           send_error "timeout!\n"
           exit 1
         }
-        expect ".NET Core SDK ${if sdk ? version then sdk.version else sdk_8_0.version}"
+        expect ".NET Core SDK ${if sdk ? version then sdk.version else dotnet_7.sdk.version}"
         expect "{\"Event\":\"started\","
         send \x03
         expect eof
@@ -73,9 +73,9 @@ let finalPackage = buildDotnetModule rec {
     '';
   in {
     # Make sure we can run OmniSharp with any supported SDK version, as well as without
-    with-net6-sdk = with-sdk dotnetCorePackages.sdk_6_0;
-    with-net7-sdk = with-sdk dotnetCorePackages.sdk_7_0;
-    with-net8-sdk = with-sdk dotnetCorePackages.sdk_8_0;
+    with-net6-sdk = with-sdk dotnet_6.sdk;
+    with-net7-sdk = with-sdk dotnet_7.sdk;
+    with-net8-sdk = with-sdk dotnet_8.sdk;
     no-sdk = with-sdk null;
   };
 
diff --git a/pkgs/games/BeatSaberModManager/default.nix b/pkgs/games/BeatSaberModManager/default.nix
index a4b53810244d..3435febda2eb 100644
--- a/pkgs/games/BeatSaberModManager/default.nix
+++ b/pkgs/games/BeatSaberModManager/default.nix
@@ -1,14 +1,12 @@
 {
   lib,
-  dotnet-sdk,
   stdenv,
   substituteAll,
 
-  buildDotnetModule,
+  dotnet_7,
+  dotnet_6,
   fetchFromGitHub,
 
-  dotnetCorePackages,
-
   libX11,
   libICE,
   libSM,
@@ -16,8 +14,10 @@
 
   xdg-utils,
 }:
+let
+  dotnet = dotnet_7.withExtraSDKs [ dotnet_6.sdk ];
 
-buildDotnetModule rec {
+in dotnet.buildDotnetModule rec {
   pname = "BeatSaberModManager";
   version = "0.0.5";
 
@@ -29,13 +29,6 @@ buildDotnetModule rec {
     fetchSubmodules = true; # It vendors BSIPA-Linux
   };
 
-  dotnet-sdk = with dotnetCorePackages; combinePackages [
-    sdk_7_0
-    sdk_6_0
-  ];
-
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
-
   projectFile = [ "BeatSaberModManager/BeatSaberModManager.csproj" ];
 
   executables = [ "BeatSaberModManager" ];
diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
index 31d0f84fce99..bb909e86d6c0 100644
--- a/pkgs/games/openra/build-engine.nix
+++ b/pkgs/games/openra/build-engine.nix
@@ -1,10 +1,10 @@
-{ lib, buildDotnetModule, dotnetCorePackages
+{ lib, dotnet_6
 , fetchFromGitHub
 , SDL2, freetype, openal, lua51Packages
 }:
 engine:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "openra-${engine.build}";
   inherit (engine) version;
 
@@ -17,9 +17,6 @@ buildDotnetModule rec {
 
   nugetDeps = engine.deps;
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   useAppHost = false;
 
   dotnetFlags = [ "-p:Version=0.0.0.0" ]; # otherwise dotnet build complains, version is saved in VERSION file anyway
@@ -67,7 +64,7 @@ buildDotnetModule rec {
     # Create Nix wrappers to the application scripts which setup the needed environment
     for bin in $(find $out/.bin-unwrapped -type f); do
       makeWrapper "$bin" "$out/bin/$(basename "$bin")" \
-        --prefix "PATH" : "${lib.makeBinPath [ dotnet-runtime ]}"
+        --prefix "PATH" : "${lib.makeBinPath [ dotnet_6.runtime ]}"
     done
   '';
 
diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
index 60e372a768ec..351f8f47be8a 100644
--- a/pkgs/games/osu-lazer/default.nix
+++ b/pkgs/games/osu-lazer/default.nix
@@ -1,8 +1,7 @@
 { lib
 , stdenvNoCC
-, buildDotnetModule
+, dotnet_8
 , fetchFromGitHub
-, dotnetCorePackages
 , makeDesktopItem
 , copyDesktopItems
 , ffmpeg
@@ -15,7 +14,7 @@
 , udev
 }:
 
-buildDotnetModule rec {
+dotnet_8.buildDotnetModule rec {
   pname = "osu-lazer";
   version = "2024.302.1";
 
@@ -29,9 +28,6 @@ buildDotnetModule rec {
   projectFile = "osu.Desktop/osu.Desktop.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   nativeBuildInputs = [ copyDesktopItems ];
 
   runtimeDeps = [
diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
index d39a0940aa20..17e3c89e1a8b 100644
--- a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
+++ b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
@@ -1,6 +1,6 @@
 { lib
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_6
+, dotnet_8
 , fetchFromGitHub
 , wrapGAppsHook
 , iconConvTools
@@ -34,7 +34,10 @@ let
   version = "0.25.1";
   pname = "space-station-14-launcher";
 in
-buildDotnetModule rec {
+let
+  dotnet = dotnet_8.withExtraSDKs [ dotnet_6.sdk ];
+
+in dotnet.buildDotnetModule rec {
   inherit pname;
 
   # Workaround to prevent buildDotnetModule from overriding assembly versions.
@@ -63,10 +66,6 @@ buildDotnetModule rec {
     updateScript = ./update.sh;
   };
 
-  # SDK 6.0 required for Robust.LoaderApi
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_8_0 sdk_6_0 ];
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
-
   dotnetFlags = [
     "-p:FullRelease=true"
     "-p:RobustILLink=true"
diff --git a/pkgs/games/vintagestory/default.nix b/pkgs/games/vintagestory/default.nix
index 182f0621bfed..fd98e0cf22e9 100644
--- a/pkgs/games/vintagestory/default.nix
+++ b/pkgs/games/vintagestory/default.nix
@@ -15,7 +15,7 @@
 , libglvnd
 , pipewire
 , libpulseaudio
-, dotnet-runtime_7
+, dotnet_7
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper copyDesktopItems ];
 
-  buildInputs = [ dotnet-runtime_7 ];
+  buildInputs = [ dotnet_7.runtime ];
 
   runtimeLibs = lib.makeLibraryPath ([
     gtk2
@@ -69,10 +69,10 @@ stdenv.mkDerivation rec {
   '';
 
   preFixup = ''
-    makeWrapper ${dotnet-runtime_7}/bin/dotnet $out/bin/vintagestory \
+    makeWrapper ${dotnet_7.runtime}/bin/dotnet $out/bin/vintagestory \
       --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
       --add-flags $out/share/vintagestory/Vintagestory.dll
-    makeWrapper ${dotnet-runtime_7}/bin/dotnet $out/bin/vintagestory-server \
+    makeWrapper ${dotnet_7.runtime}/bin/dotnet $out/bin/vintagestory-server \
       --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
       --add-flags $out/share/vintagestory/VintagestoryServer.dll
   '' + ''
diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index 63a0e5e4e35f..1ff04c6233c1 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -1,11 +1,11 @@
-{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
+{ lib, fetchFromGitHub, dotnet_6, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
 , copyDesktopItems, makeDesktopItem, makeWrapper
 , useSteamRun ? true }:
 
 let
   rev = "1.0.7";
 in
-  buildDotnetModule rec {
+  dotnet_6.buildDotnetModule rec {
     pname = "XIVLauncher";
     version = rev;
 
diff --git a/pkgs/servers/bililiverecorder/default.nix b/pkgs/servers/bililiverecorder/default.nix
index e37c357089f0..511ed50b651f 100644
--- a/pkgs/servers/bililiverecorder/default.nix
+++ b/pkgs/servers/bililiverecorder/default.nix
@@ -2,15 +2,16 @@
 , stdenv
 , fetchzip
 , makeWrapper
+, dotnet_6
 , dotnetCorePackages
 }:
 
 let
   pname = "bililiverecorder";
 
-  dotnet = with dotnetCorePackages; combinePackages [
-    runtime_6_0
-    aspnetcore_6_0
+  dotnet = with dotnet_6; dotnetCorePackages.combinePackages [
+    runtime
+    aspnetcore
   ];
 
   version = "2.10.1";
diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index d82f7fd1c9ec..ccc8470ecd42 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -1,13 +1,12 @@
 { lib
 , stdenv
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_6
 , openssl
 , mono
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "jackett";
   version = "0.21.1915";
 
@@ -21,7 +20,7 @@ buildDotnetModule rec {
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
   nugetDeps = ./deps.nix;
 
-  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
+  dotnet-runtime = dotnet_6.aspnetcore;
 
   dotnetInstallFlags = [ "-p:TargetFramework=net6.0" ];
 
diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index 0f1947c65fda..4e0e8c9f7e74 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -3,8 +3,7 @@
 , fetchurl
 , nixosTests
 , stdenv
-, dotnetCorePackages
-, buildDotnetModule
+, dotnet_6
 , ffmpeg
 , fontconfig
 , freetype
@@ -12,7 +11,7 @@
 , sqlite
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "jellyfin";
   version = "10.8.13"; # ensure that jellyfin-web has matching version
 
@@ -40,8 +39,7 @@ buildDotnetModule rec {
     fontconfig
     freetype
   ];
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
+  dotnet-runtime = dotnet_6.aspnetcore;
   dotnetBuildFlags = [ "--no-self-contained" ];
 
   preInstall = ''
diff --git a/pkgs/servers/lidarr/default.nix b/pkgs/servers/lidarr/default.nix
index 06a51b450331..df3910fdd40f 100644
--- a/pkgs/servers/lidarr/default.nix
+++ b/pkgs/servers/lidarr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, chromaprint, makeWrapper, icu, dotnet-runtime, openssl, nixosTests }:
+{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, chromaprint, makeWrapper, icu, dotnet_6, openssl, nixosTests }:
 
 let
   os = if stdenv.isDarwin then "osx" else "linux";
@@ -28,7 +28,7 @@ in stdenv.mkDerivation rec {
 
     mkdir -p $out/{bin,share/${pname}-${version}}
     cp -r * $out/share/${pname}-${version}/.
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Lidarr \
+    makeWrapper "${dotnet_6.runtime}/bin/dotnet" $out/bin/Lidarr \
       --add-flags "$out/share/${pname}-${version}/Lidarr.dll" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
         curl sqlite libmediainfo icu  openssl ]}
diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
index 4165a6ff4390..95692eff718a 100644
--- a/pkgs/servers/nosql/eventstore/default.nix
+++ b/pkgs/servers/nosql/eventstore/default.nix
@@ -1,8 +1,7 @@
 { lib
 , git
-, dotnetCorePackages
+, dotnet_6
 , glibcLocales
-, buildDotnetModule
 , fetchFromGitHub
 , bintools
 , stdenv
@@ -12,7 +11,7 @@ let
   mainProgram = "EventStore.ClusterNode";
 in
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "EventStore";
   version = "23.6.0";
 
@@ -27,8 +26,7 @@ buildDotnetModule rec {
   # Fixes application reporting 0.0.0.0 as its version.
   MINVERVERSIONOVERRIDE = version;
 
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
+  dotnet-runtime = dotnet_6.aspnetcore;
 
   nativeBuildInputs = [ git glibcLocales bintools ];
 
diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
index 6e53489af971..c6600971583f 100644
--- a/pkgs/servers/prowlarr/default.nix
+++ b/pkgs/servers/prowlarr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet-runtime, openssl, nixosTests, zlib }:
+{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet_6, openssl, nixosTests, zlib }:
 
 let
   pname = "prowlarr";
@@ -44,7 +44,7 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/{bin,share/${pname}-${version}}
     cp -r * $out/share/${pname}-${version}/.
 
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Prowlarr \
+    makeWrapper "${dotnet_6.runtime}/bin/dotnet" $out/bin/Prowlarr \
       --add-flags "$out/share/${pname}-${version}/Prowlarr.dll" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
         curl sqlite libmediainfo mono openssl icu zlib ]}
diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
index ea840413f5ef..5b1d898cc009 100644
--- a/pkgs/servers/radarr/default.nix
+++ b/pkgs/servers/radarr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet-runtime, openssl, nixosTests, zlib }:
+{ lib, stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet_6, openssl, nixosTests, zlib }:
 
 let
   os = if stdenv.isDarwin then "osx" else "linux";
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/{bin,share/${pname}-${version}}
     cp -r * $out/share/${pname}-${version}/.
 
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Radarr \
+    makeWrapper "${dotnet_6.runtime}/bin/dotnet" $out/bin/Radarr \
       --add-flags "$out/share/${pname}-${version}/Radarr.dll" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
         curl sqlite libmediainfo mono openssl icu zlib ]}
diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
index 2c80eb30e458..5f70779457cc 100644
--- a/pkgs/servers/readarr/default.nix
+++ b/pkgs/servers/readarr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet-runtime, openssl, nixosTests }:
+{ lib, stdenv, fetchurl, libmediainfo, sqlite, curl, makeWrapper, icu, dotnet_6, openssl, nixosTests }:
 
 let
   os = if stdenv.isDarwin then "osx" else "linux";
@@ -28,7 +28,7 @@ in stdenv.mkDerivation rec {
 
     mkdir -p $out/{bin,share/${pname}-${version}}
     cp -r * $out/share/${pname}-${version}/.
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Readarr \
+    makeWrapper "${dotnet_6.runtime}/bin/dotnet" $out/bin/Readarr \
       --add-flags "$out/share/${pname}-${version}/Readarr.dll" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ curl sqlite libmediainfo icu openssl ]}
 
@@ -51,4 +51,3 @@ in stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
   };
 }
-
diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
index cf56476719a1..24da42a3a71f 100644
--- a/pkgs/servers/sonarr/default.nix
+++ b/pkgs/servers/sonarr/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dotnet-runtime, icu, ffmpeg, openssl, sqlite, curl, makeWrapper, nixosTests }:
+{ lib, stdenv, fetchurl, dotnet_6, icu, ffmpeg, openssl, sqlite, curl, makeWrapper, nixosTests }:
 
 let
   os = if stdenv.isDarwin then "osx" else "linux";
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/{bin,share/sonarr-${version}}
     cp -r * $out/share/sonarr-${version}/.
 
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/NzbDrone \
+    makeWrapper "${dotnet_6.runtime}/bin/dotnet" $out/bin/NzbDrone \
       --add-flags "$out/share/sonarr-${version}/Sonarr.dll" \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg ]} \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ curl sqlite openssl icu ]}
diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
index eb9783413b4a..544ebf200399 100644
--- a/pkgs/servers/web-apps/kavita/default.nix
+++ b/pkgs/servers/web-apps/kavita/default.nix
@@ -1,9 +1,8 @@
 { lib
 , stdenvNoCC
 , fetchFromGitHub
-, buildDotnetModule
 , buildNpmPackage
-, dotnetCorePackages
+, dotnet_6
 , nixosTests
 , substituteAll
 }:
@@ -19,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-jNhiwyz6iVSLlvMNjI689TwQYuEvTJ+QaPvvDQ4UOwc=";
   };
 
-  backend = buildDotnetModule {
+  backend = dotnet_6.buildDotnetModule {
     pname = "kavita-backend";
     inherit (finalAttrs) version src;
 
@@ -35,8 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     projectFile = "API/API.csproj";
     nugetDeps = ./nuget-deps.nix;
-    dotnet-sdk = dotnetCorePackages.sdk_6_0;
-    dotnet-runtime = dotnetCorePackages.aspnetcore_6_0;
+    dotnet-runtime = dotnet_6.aspnetcore;
   };
 
   frontend =  buildNpmPackage {
diff --git a/pkgs/servers/web-apps/slskd/default.nix b/pkgs/servers/web-apps/slskd/default.nix
index a085edfb1e14..70cda5d9e5d1 100644
--- a/pkgs/servers/web-apps/slskd/default.nix
+++ b/pkgs/servers/web-apps/slskd/default.nix
@@ -1,8 +1,7 @@
 { lib
 , buildNpmPackage
 , fetchFromGitHub
-, dotnetCorePackages
-, buildDotnetModule
+, dotnet_7
 , mono
 , nodejs_18
 }:
@@ -38,13 +37,12 @@ let
     '';
   };
 
-in buildDotnetModule {
+in dotnet_7.buildDotnetModule {
   inherit pname version src meta;
 
   runtimeDeps = [ mono ];
 
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.aspnetcore_7_0;
+  dotnet-runtime = dotnet_7.aspnetcore;
 
   projectFile = "slskd.sln";
 
diff --git a/pkgs/test/dotnet/project-references/default.nix b/pkgs/test/dotnet/project-references/default.nix
index f40b9196c209..87fc10389d3a 100644
--- a/pkgs/test/dotnet/project-references/default.nix
+++ b/pkgs/test/dotnet/project-references/default.nix
@@ -3,8 +3,7 @@
 # https://nixos.org/manual/nixpkgs/unstable/index.html#packaging-a-dotnet-application
 
 { lib
-, dotnet-sdk
-, buildDotnetModule
+, dotnet_6
 , runCommand
 }:
 
@@ -13,9 +12,9 @@ let
 
   # Specify the TargetFramework via an environment variable so that we don't
   # have to update the .csproj files when updating dotnet-sdk
-  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet-sdk)}";
+  TargetFramework = "net${lib.versions.majorMinor (lib.getVersion dotnet_6.sdk)}";
 
-  library = buildDotnetModule {
+  library = dotnet_6.buildDotnetModule {
     name = "project-references-test-library";
     src = ./library;
     inherit nugetDeps TargetFramework;
@@ -23,7 +22,7 @@ let
     packNupkg = true;
   };
 
-  application = buildDotnetModule {
+  application = dotnet_6.buildDotnetModule {
     name = "project-references-test-application";
     src = ./application;
     inherit nugetDeps TargetFramework;
diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
index 9f39fb7fb5c0..180aa89a76b3 100644
--- a/pkgs/tools/X11/opentabletdriver/default.nix
+++ b/pkgs/tools/X11/opentabletdriver/default.nix
@@ -1,5 +1,5 @@
 { lib
-, buildDotnetModule
+, dotnet_6
 , fetchFromGitHub
 , gtk3
 , libX11
@@ -16,7 +16,7 @@
 , coreutils
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "OpenTabletDriver";
   version = "0.6.4.0";
 
diff --git a/pkgs/tools/admin/pbm/default.nix b/pkgs/tools/admin/pbm/default.nix
index e681d6f286db..42108fc3b09a 100644
--- a/pkgs/tools/admin/pbm/default.nix
+++ b/pkgs/tools/admin/pbm/default.nix
@@ -1,6 +1,6 @@
-{ buildDotnetGlobalTool, lib }:
+{ dotnet_6, lib }:
 
-buildDotnetGlobalTool {
+dotnet_6.buildDotnetGlobalTool {
   pname = "pbm";
   version = "1.3.2";
 
diff --git a/pkgs/tools/backup/discordchatexporter-cli/default.nix b/pkgs/tools/backup/discordchatexporter-cli/default.nix
index 518113e0b217..f49ca1baed52 100644
--- a/pkgs/tools/backup/discordchatexporter-cli/default.nix
+++ b/pkgs/tools/backup/discordchatexporter-cli/default.nix
@@ -1,12 +1,11 @@
 { lib
-, buildDotnetModule
-, dotnetCorePackages
+, dotnet_7
 , fetchFromGitHub
 , testers
 , discordchatexporter-cli
 }:
 
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "discordchatexporter-cli";
   version = "2.41.2";
 
@@ -19,8 +18,6 @@ buildDotnetModule rec {
 
   projectFile = "DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj";
   nugetDeps = ./deps.nix;
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
 
   postFixup = ''
     ln -s $out/bin/DiscordChatExporter.Cli $out/bin/discordchatexporter-cli
diff --git a/pkgs/tools/games/opentracker/default.nix b/pkgs/tools/games/opentracker/default.nix
index 6bb5fc8ff207..5cb83d2c45ae 100644
--- a/pkgs/tools/games/opentracker/default.nix
+++ b/pkgs/tools/games/opentracker/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
   stdenv,
-  buildDotnetModule,
   fetchFromGitHub,
   autoPatchelfHook,
   wrapGAppsHook,
-  dotnetCorePackages,
+  dotnet_6,
   fontconfig,
   gtk3,
   libunwind,
@@ -13,7 +12,7 @@
   xinput,
   xorg,
 }:
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "opentracker";
   version = "1.8.5";
 
@@ -26,8 +25,6 @@ buildDotnetModule rec {
 
   patches = [./remove-project.patch];
 
-  dotnet-runtime = dotnetCorePackages.runtime_6_0;
-
   nugetDeps = ./deps.nix;
 
   projectFile = "OpenTracker.sln";
diff --git a/pkgs/tools/games/ps3-disc-dumper/default.nix b/pkgs/tools/games/ps3-disc-dumper/default.nix
index e097ebd93d2b..dd3f969d4d6e 100644
--- a/pkgs/tools/games/ps3-disc-dumper/default.nix
+++ b/pkgs/tools/games/ps3-disc-dumper/default.nix
@@ -1,11 +1,11 @@
 { lib
-, buildDotnetModule
+, dotnet_6
 , fetchFromGitHub
 , zlib
 , openssl
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "ps3-disc-dumper";
   version = "3.2.3";
 
diff --git a/pkgs/tools/games/scarab/default.nix b/pkgs/tools/games/scarab/default.nix
index c71502b7f506..fcd4ab2f878b 100644
--- a/pkgs/tools/games/scarab/default.nix
+++ b/pkgs/tools/games/scarab/default.nix
@@ -1,5 +1,5 @@
 { lib
-, buildDotnetModule
+, dotnet_6
 , fetchFromGitHub
 , glibc
 , zlib
@@ -14,7 +14,7 @@
 , makeDesktopItem
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "scarab";
   version = "2.5.0.0";
 
diff --git a/pkgs/tools/misc/depotdownloader/default.nix b/pkgs/tools/misc/depotdownloader/default.nix
index 419b58bfa722..26ed0815602c 100644
--- a/pkgs/tools/misc/depotdownloader/default.nix
+++ b/pkgs/tools/misc/depotdownloader/default.nix
@@ -1,9 +1,9 @@
 { lib
-, buildDotnetModule
+, dotnet_6
 , fetchFromGitHub
 }:
 
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "depotdownloader";
   version = "2.5.0";
 
diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
index 04b485427547..ef2fbe6e4af7 100644
--- a/pkgs/tools/misc/pre-commit/default.nix
+++ b/pkgs/tools/misc/pre-commit/default.nix
@@ -4,7 +4,7 @@
 , libiconv
 , cargo
 , coursier
-, dotnet-sdk
+, dotnet_6
 , git
 , glibcLocales
 , go
@@ -48,7 +48,7 @@ buildPythonApplication rec {
   nativeCheckInputs = [
     cargo
     coursier
-    dotnet-sdk
+    dotnet_6.sdk
     git
     glibcLocales
     go
@@ -90,7 +90,7 @@ buildPythonApplication rec {
            VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8
 
     # Resolve `.NET location: Not found` errors for dotnet tests
-    export DOTNET_ROOT="${dotnet-sdk}"
+    export DOTNET_ROOT="${dotnet_6.sdk}"
 
     export HOME=$(mktemp -d)
 
diff --git a/pkgs/tools/networking/mqttmultimeter/default.nix b/pkgs/tools/networking/mqttmultimeter/default.nix
index 1edb48a62cbb..666c6f3fe23f 100644
--- a/pkgs/tools/networking/mqttmultimeter/default.nix
+++ b/pkgs/tools/networking/mqttmultimeter/default.nix
@@ -1,9 +1,7 @@
 { lib
 , stdenv
-, dotnetCorePackages
-, dotnet-runtime_6
-, dotnet-runtime_7
-, buildDotnetModule
+, dotnet_6
+, dotnet_7
 , fetchFromGitHub
 , autoPatchelfHook
 , fontconfig
@@ -19,18 +17,13 @@
 let
   version = "1.7.0.211";
 
-  sdk =
+  dotnetPackages =
     if lib.versionAtLeast (lib.versions.majorMinor version) "1.7"
-    then dotnetCorePackages.sdk_7_0
-    else dotnetCorePackages.sdk_6_0;
-
-  runtime =
-    if lib.versionAtLeast (lib.versions.majorMinor version) "1.7"
-    then dotnet-runtime_7
-    else dotnet-runtime_6;
+    then dotnet_7
+    else dotnet_6;
 
 in
-buildDotnetModule rec {
+dotnetPackages.buildDotnetModule rec {
   pname = "mqttmultimeter";
   inherit version;
 
@@ -45,8 +38,6 @@ buildDotnetModule rec {
 
   projectFile = [ "mqttMultimeter.sln" ];
   nugetDeps = ./deps.nix;
-  dotnet-sdk = sdk;
-  dotnet-runtime = runtime;
   executables = [ "mqttMultimeter" ];
 
   nativeBuildInputs = [
diff --git a/pkgs/tools/security/certdump/default.nix b/pkgs/tools/security/certdump/default.nix
index 7b5b6744b345..140b59132c38 100644
--- a/pkgs/tools/security/certdump/default.nix
+++ b/pkgs/tools/security/certdump/default.nix
@@ -1,11 +1,10 @@
 { lib
-, buildDotnetModule
 , fetchFromGitHub
-, dotnetCorePackages
+, dotnet_7
 , callPackage
 }:
 
-buildDotnetModule rec {
+dotnet_7.buildDotnetModule rec {
   pname = "certdump";
   version = "unstable-2023-07-12";
 
@@ -23,8 +22,7 @@ buildDotnetModule rec {
   executables = [ "CertDump" ];
   xBuildFiles = [ "CertDump/CertDump.csproj" ];
 
-  dotnet-runtime = dotnetCorePackages.aspnetcore_7_0;
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
+  dotnet-runtime = dotnet_7.aspnetcore;
 
   dotnetFlags = [
     "-property:ImportByWildcardBeforeSolution=false"
diff --git a/pkgs/tools/security/networkminer/default.nix b/pkgs/tools/security/networkminer/default.nix
index 6e762ef543fe..558f108479d1 100644
--- a/pkgs/tools/security/networkminer/default.nix
+++ b/pkgs/tools/security/networkminer/default.nix
@@ -1,12 +1,12 @@
 { lib
-, buildDotnetModule
+, dotnet_6
 , fetchurl
 , unzip
 , dos2unix
 , msbuild
 , mono
 }:
-buildDotnetModule rec {
+dotnet_6.buildDotnetModule rec {
   pname = "networkminer";
   version = "2.8";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30f065f6d235..5226babf94a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -921,12 +921,22 @@ with pkgs;
 
   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
 
-  buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { };
-  nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { };
+  inherit (dotnetCorePackages)
+    dotnet_6-bin
+    dotnet_7-bin
+    dotnet_8-bin
+    dotnet_9-bin
+    dotnet_6
+    dotnet_7
+    dotnet_8
+    dotnet_9;
+
+  buildDotnetModule = callPackage ../build-support/dotnet/build-dotnet-module { dotnet = dotnet_6; };
+  nuget-to-nix = callPackage ../build-support/dotnet/nuget-to-nix { dotnet = dotnet_6; };
   mkNugetSource = callPackage ../build-support/dotnet/make-nuget-source { };
   mkNugetDeps = callPackage ../build-support/dotnet/make-nuget-deps { };
 
-  buildDotnetGlobalTool = callPackage ../build-support/dotnet/build-dotnet-global-tool { };
+  buildDotnetGlobalTool = callPackage ../build-support/dotnet/build-dotnet-global-tool { dotnet = dotnet_6; };
 
   fsautocomplete = callPackage ../development/tools/fsautocomplete { };
 
@@ -3227,7 +3237,7 @@ with pkgs;
 
   aptly = callPackage ../tools/misc/aptly { };
 
-  ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { };
+  ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { dotnet_8 = dotnet_8-bin; };
 
   archivebox = callPackage ../applications/misc/archivebox { };
 
diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 89fba136259e..654e8b323593 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -2,7 +2,6 @@
 , lib
 , pkgs
 , buildDotnetPackage
-, buildDotnetModule
 , fetchurl
 , fetchFromGitHub
 , fetchNuGet
