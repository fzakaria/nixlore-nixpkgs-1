From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] stardrop: fhs
Date: Sat, 31 Aug 2024 17:57:04 +0000
Message-ID: <338661.patch.b8295fd607b8@nixpkgs.nixlore.dev>
In-Reply-To: <338661@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661/commits/b8295fd607b8bc8bf5810f2c8111bd4a2e2028a8
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardrop/csproj-build.patch   | 92 +++++++++++++++++++
 pkgs/by-name/st/stardrop/package.nix          | 79 ++++++++++++----
 .../st/stardrop/patches/csproj-for-nix.patch  | 92 -------------------
 3 files changed, 153 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/st/stardrop/csproj-build.patch
 delete mode 100644 pkgs/by-name/st/stardrop/patches/csproj-for-nix.patch

diff --git a/pkgs/by-name/st/stardrop/csproj-build.patch b/pkgs/by-name/st/stardrop/csproj-build.patch
new file mode 100644
index 000000000000..7f003e112660
--- /dev/null
+++ b/pkgs/by-name/st/stardrop/csproj-build.patch
@@ -0,0 +1,92 @@
+diff --git a/Stardrop/Stardrop.csproj b/Stardrop/Stardrop.csproj
+index 3eb4c3a..7342618 100644
+--- a/Stardrop/Stardrop.csproj
++++ b/Stardrop/Stardrop.csproj
+@@ -82,87 +82,4 @@
+ 			<Generator>MSBuild:Compile</Generator>
+ 		</Content>
+ 	</ItemGroup>
+-
+-	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='linux-x64'">
+-		<WSL Include="wsl" Condition="$([MSBuild]::IsOSPlatform('Windows'))" />
+-		<BashScript Include="$(ProjectDir)\Assets\Stardrop.sh" />
+-		<RenameExecutableLinux Include="$(PublishDir)\Stardrop" />
+-		<RenameDatabaseLinux Include="$(PublishDir)\Stardrop.pdb" />
+-		<ZipName Include="Stardrop-linux-x64.zip" />
+-	</ItemGroup>
+-
+-	<Target Name="FolderProfile - Linux" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='linux-x64'">
+-		<Delete Files="$(PublishDir)/$(ZipName)" />
+-
+-		<Copy SourceFiles="@(RenameExecutableLinux)" DestinationFiles="@(RenameExecutableLinux-&gt;Replace('Stardrop','Internal'))" />
+-		<Copy SourceFiles="@(RenameDatabaseLinux)" DestinationFiles="@(RenameDatabaseLinux-&gt;Replace('Stardrop','Internal'))" />
+-		<Delete Files="@(RenameExecutableLinux);@(RenameDatabaseLinux)" />
+-
+-		<Copy SourceFiles="@(BashScript)" DestinationFolder="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) mkdir Stardrop" WorkingDirectory="$(PublishDir)" />
+-
+-		<Move SourceFiles="$(PublishDir)/Internal;$(PublishDir)/Internal.pdb;$(PublishDir)/Stardrop.sh" DestinationFolder="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) mv Themes Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) mv i18n Stardrop" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) chmod 755 Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) chmod +x Stardrop.sh" WorkingDirectory="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) chmod 644 Internal" WorkingDirectory="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) chmod 644 Internal.pdb" WorkingDirectory="$(PublishDir)/Stardrop" />
+-		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop" WorkingDirectory="$(PublishDir)" />
+-
+-		<RemoveDir Directories="$(PublishDir)/Stardrop" />
+-	</Target>
+-
+-	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='osx-x64'">
+-		<WSL Include="wsl" />
+-		<TempFolderPath Include="Stardrop_Temp" />
+-		<AppFolderPath Include="$(ProjectDir)Assets\Stardrop.app" />
+-		<MacOSFolderPath Include="Stardrop.app\Contents\MacOS" />
+-		<InfoPath Include="$(ProjectDir)\Assets\Info.plist" />
+-		<IconPath Include="$(ProjectDir)\Assets\Stardrop.icns" />
+-		<ZipName Include="Stardrop-osx-x64.zip" />
+-	</ItemGroup>
+-
+-	<Target Name="FolderProfile - MacOS" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='osx-x64'">
+-		<Exec Command="del @(ZipName) 2&gt;nul" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="xcopy /E /I /Y &quot;@(AppFolderPath)&quot; Stardrop.app" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="move Themes @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move i18n @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move *.dylib @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move Stardrop @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="move Stardrop.pdb @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
+-
+-		<Copy SourceFiles="@(InfoPath)" DestinationFolder="$(PublishDir)/Stardrop.app/Contents" />
+-		<Copy SourceFiles="@(IconPath)" DestinationFolder="$(PublishDir)/Stardrop.app/Contents/Resources" />
+-
+-		<Exec Command="@(WSL) chmod +x Stardrop" WorkingDirectory="$(PublishDir)@(MacOSFolderPath)" />
+-
+-		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop.app" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="rmdir Stardrop.app /S /Q" WorkingDirectory="$(PublishDir)" />
+-	</Target>
+-
+-
+-	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='win-x64'">
+-		<WSL Include="wsl" />
+-		<TempFolderPath Include="Stardrop_Temp" />
+-		<ZipName Include="Stardrop-win-x64.zip" />
+-	</ItemGroup>
+-
+-	<Target Name="FolderProfile - Windows" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='win-x64'">
+-		<Exec Command="del @(ZipName) 2&gt;nul" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) mkdir @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="@(WSL) mv Themes @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) mv i18n @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) mv Stardrop.exe Stardrop.pdb @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
+-
+-		<Exec Command="ren @(TempFolderPath) Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop" WorkingDirectory="$(PublishDir)" />
+-		<Exec Command="rmdir Stardrop /S /Q" WorkingDirectory="$(PublishDir)" />
+-	</Target>
+ </Project>
diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
index f45408220b21..2a8478d05f77 100644
--- a/pkgs/by-name/st/stardrop/package.nix
+++ b/pkgs/by-name/st/stardrop/package.nix
@@ -1,40 +1,83 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildDotnetModule,
-  dotnetCorePackages,
-  zip,
+{ lib
+, fetchFromGitHub
+, buildFHSEnv
+, appimageTools
+, buildDotnetModule
+, dotnetCorePackages
+, writeShellScript
+, makeDesktopItem
+, copyDesktopItems
+, extraThemes ? [ ]
 }:
 
-buildDotnetModule rec {
+let
+  # Function to convert a word to PascalCase
+  pascal = x: lib.toUpper (lib.substring 0 1 x) + lib.substring 1 (lib.stringLength x) x;
+
   pname = "stardrop";
   version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "Floogen";
-    repo = "${pname}";
+    repo = pname;
     rev = "v${version}";
     hash = "sha256-VN0SrvBT5JUNraeh6YyRhcnoOl+mOB2/zk/rQeJidI8=";
   };
 
-  patches = [
-    ./patches/csproj-for-nix.patch
-  ];
+  unwrapped = buildDotnetModule {
+    inherit pname version src;
+
+    patches = [ ./csproj-build.patch ];
+
+    projectFile = "${pascal pname}/${pascal pname}.csproj";
+    executables = ["${pascal pname}"];
+
+    dotnet-sdk = dotnetCorePackages.sdk_7_0;
+    dotnet-runtime = dotnetCorePackages.runtime_7_0;
+    nugetDeps = ./deps.nix;
 
-  projectFile = "Stardrop/Stardrop.csproj";
-  buildInputs = [ zip ];
+    postInstall = ''
+      mkdir -pv $out/share/icon/
+      cp ${pascal pname}/Assets/icon.ico $out/share/icon/${pname}.ico
+      for theme in ${lib.concatStringsSep " " (map (t: "${t}") extraThemes)}; do
+        cp -rv $theme $out/lib/${pname}/Themes/
+      done
+    '';
 
-  dotnet-sdk = dotnetCorePackages.sdk_7_0;
-  dotnet-runtime = dotnetCorePackages.runtime_7_0;
+    nativeBuildInputs = [ copyDesktopItems ];
 
-  nugetDeps = ./deps.nix;
+    desktopItems = [
+    (makeDesktopItem {
+      name = "${pascal pname}";
+      exec = "${pname}";
+      icon = "${pname}";
+      comment = meta.description;
+      desktopName = "${pname}";
+      categories = [ "Game" ];
+      startupWMClass = "${pname}";
+      })
+    ];
+  };
 
   meta = {
     description = "Stardrop is an open-source, cross-platform mod manager for the game Stardew Valley";
     homepage = "https://github.com/Floogen/Stardrop";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jh-devv ];
-    mainProgram = "stardrop";
     platforms = lib.platforms.all;
   };
-}
+
+  fhs = buildFHSEnv (
+    appimageTools.defaultFhsEnvArgs // {
+      inherit pname version meta;
+      runScript = writeShellScript "${pname}-wrapper.sh" ''
+        exec ${unwrapped}/bin/${pascal pname} "$@"
+      '';
+
+      extraInstallCommands = ''
+        cp -r ${unwrapped}/share $out/share
+      '';
+    }
+  );
+
+in fhs
diff --git a/pkgs/by-name/st/stardrop/patches/csproj-for-nix.patch b/pkgs/by-name/st/stardrop/patches/csproj-for-nix.patch
deleted file mode 100644
index 7f003e112660..000000000000
--- a/pkgs/by-name/st/stardrop/patches/csproj-for-nix.patch
+++ /dev/null
@@ -1,92 +0,0 @@
-diff --git a/Stardrop/Stardrop.csproj b/Stardrop/Stardrop.csproj
-index 3eb4c3a..7342618 100644
---- a/Stardrop/Stardrop.csproj
-+++ b/Stardrop/Stardrop.csproj
-@@ -82,87 +82,4 @@
- 			<Generator>MSBuild:Compile</Generator>
- 		</Content>
- 	</ItemGroup>
--
--	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='linux-x64'">
--		<WSL Include="wsl" Condition="$([MSBuild]::IsOSPlatform('Windows'))" />
--		<BashScript Include="$(ProjectDir)\Assets\Stardrop.sh" />
--		<RenameExecutableLinux Include="$(PublishDir)\Stardrop" />
--		<RenameDatabaseLinux Include="$(PublishDir)\Stardrop.pdb" />
--		<ZipName Include="Stardrop-linux-x64.zip" />
--	</ItemGroup>
--
--	<Target Name="FolderProfile - Linux" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='linux-x64'">
--		<Delete Files="$(PublishDir)/$(ZipName)" />
--
--		<Copy SourceFiles="@(RenameExecutableLinux)" DestinationFiles="@(RenameExecutableLinux-&gt;Replace('Stardrop','Internal'))" />
--		<Copy SourceFiles="@(RenameDatabaseLinux)" DestinationFiles="@(RenameDatabaseLinux-&gt;Replace('Stardrop','Internal'))" />
--		<Delete Files="@(RenameExecutableLinux);@(RenameDatabaseLinux)" />
--
--		<Copy SourceFiles="@(BashScript)" DestinationFolder="$(PublishDir)" />
--
--		<Exec Command="@(WSL) mkdir Stardrop" WorkingDirectory="$(PublishDir)" />
--
--		<Move SourceFiles="$(PublishDir)/Internal;$(PublishDir)/Internal.pdb;$(PublishDir)/Stardrop.sh" DestinationFolder="$(PublishDir)/Stardrop" />
--		<Exec Command="@(WSL) mv Themes Stardrop" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="@(WSL) mv i18n Stardrop" WorkingDirectory="$(PublishDir)" />
--
--		<Exec Command="@(WSL) chmod 755 Stardrop" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="@(WSL) chmod +x Stardrop.sh" WorkingDirectory="$(PublishDir)/Stardrop" />
--		<Exec Command="@(WSL) chmod 644 Internal" WorkingDirectory="$(PublishDir)/Stardrop" />
--		<Exec Command="@(WSL) chmod 644 Internal.pdb" WorkingDirectory="$(PublishDir)/Stardrop" />
--		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop" WorkingDirectory="$(PublishDir)" />
--
--		<RemoveDir Directories="$(PublishDir)/Stardrop" />
--	</Target>
--
--	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='osx-x64'">
--		<WSL Include="wsl" />
--		<TempFolderPath Include="Stardrop_Temp" />
--		<AppFolderPath Include="$(ProjectDir)Assets\Stardrop.app" />
--		<MacOSFolderPath Include="Stardrop.app\Contents\MacOS" />
--		<InfoPath Include="$(ProjectDir)\Assets\Info.plist" />
--		<IconPath Include="$(ProjectDir)\Assets\Stardrop.icns" />
--		<ZipName Include="Stardrop-osx-x64.zip" />
--	</ItemGroup>
--
--	<Target Name="FolderProfile - MacOS" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='osx-x64'">
--		<Exec Command="del @(ZipName) 2&gt;nul" WorkingDirectory="$(PublishDir)" />
--
--		<Exec Command="xcopy /E /I /Y &quot;@(AppFolderPath)&quot; Stardrop.app" WorkingDirectory="$(PublishDir)" />
--
--		<Exec Command="move Themes @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="move i18n @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="move *.dylib @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="move Stardrop @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="move Stardrop.pdb @(MacOSFolderPath)" WorkingDirectory="$(PublishDir)" />
--
--		<Copy SourceFiles="@(InfoPath)" DestinationFolder="$(PublishDir)/Stardrop.app/Contents" />
--		<Copy SourceFiles="@(IconPath)" DestinationFolder="$(PublishDir)/Stardrop.app/Contents/Resources" />
--
--		<Exec Command="@(WSL) chmod +x Stardrop" WorkingDirectory="$(PublishDir)@(MacOSFolderPath)" />
--
--		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop.app" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="rmdir Stardrop.app /S /Q" WorkingDirectory="$(PublishDir)" />
--	</Target>
--
--
--	<ItemGroup Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='win-x64'">
--		<WSL Include="wsl" />
--		<TempFolderPath Include="Stardrop_Temp" />
--		<ZipName Include="Stardrop-win-x64.zip" />
--	</ItemGroup>
--
--	<Target Name="FolderProfile - Windows" AfterTargets="Publish" Condition="$(Configuration)=='Release' And $(RuntimeIdentifier)=='win-x64'">
--		<Exec Command="del @(ZipName) 2&gt;nul" WorkingDirectory="$(PublishDir)" />
--
--		<Exec Command="@(WSL) mkdir @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
--
--		<Exec Command="@(WSL) mv Themes @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="@(WSL) mv i18n @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="@(WSL) mv Stardrop.exe Stardrop.pdb @(TempFolderPath)" WorkingDirectory="$(PublishDir)" />
--
--		<Exec Command="ren @(TempFolderPath) Stardrop" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="@(WSL) zip -r @(ZipName) Stardrop" WorkingDirectory="$(PublishDir)" />
--		<Exec Command="rmdir Stardrop /S /Q" WorkingDirectory="$(PublishDir)" />
--	</Target>
- </Project>
