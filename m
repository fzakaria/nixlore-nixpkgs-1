From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dotultimate: init at 2025.2.4
Date: Mon, 14 Oct 2024 02:04:09 +0000
Message-ID: <348402.patch.0817e06bb51d@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402/commits/0817e06bb51d34d89ae62ef73520defad5c8ef70
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotultimate/dotmemory.nix |  38 +++
 pkgs/by-name/do/dotultimate/dottrace.nix  |  43 ++++
 pkgs/by-name/do/dotultimate/package.nix   | 271 ++++++++++++++++++++++
 3 files changed, 352 insertions(+)
 create mode 100644 pkgs/by-name/do/dotultimate/dotmemory.nix
 create mode 100644 pkgs/by-name/do/dotultimate/dottrace.nix
 create mode 100644 pkgs/by-name/do/dotultimate/package.nix

diff --git a/pkgs/by-name/do/dotultimate/dotmemory.nix b/pkgs/by-name/do/dotultimate/dotmemory.nix
new file mode 100644
index 000000000000..39631bdd15cb
--- /dev/null
+++ b/pkgs/by-name/do/dotultimate/dotmemory.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  mkJetBrainsAvaloniaProduct,
+}:
+mkJetBrainsAvaloniaProduct {
+  pname = "dotmemory";
+  version = "2025.2.4";
+  desktopName = "dotMemory";
+  code = "DM";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotMemory.linux-x64.2025.2.4.tar.gz";
+      hash = "sha256-gd+UyKqM3rPbn9lwYlJmduaMQI4JfLMdQTILUiaALQs=";
+    };
+    "aarch64-linux" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotMemory.linux-arm64.2025.2.4.tar.gz";
+      hash = "sha256-weHWbnW23XfmGlGpXomr/Of7jqr0xtAXD3GHIu1wgYk=";
+    };
+
+    "x86_64-darwin" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotMemory.macos-x64.2025.2.4.dmg";
+      hash = "sha256-e9bgZKoWCeipeSUpUxXaOgATUY+X3eT4bxuwGG8XGkA=";
+    };
+    "aarch64-darwin" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotMemory.macos-arm64.2025.2.4.dmg";
+      hash = "sha256-gftHaT6tZa6sXTdU4+B1DrRku/A7kD9+ItV103jh3XY=";
+    };
+  };
+
+  iconHolder = "JetBrains.dotMemory.Standalone.Avalonia.exe";
+
+  meta = {
+    homepage = "https://www.jetbrains.com/dotmemory";
+    description = ".NET Memory Profiler";
+    maintainers = with lib.maintainers; [ js6pak ];
+  };
+}
diff --git a/pkgs/by-name/do/dotultimate/dottrace.nix b/pkgs/by-name/do/dotultimate/dottrace.nix
new file mode 100644
index 000000000000..a4eb71219b70
--- /dev/null
+++ b/pkgs/by-name/do/dotultimate/dottrace.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  mkJetBrainsAvaloniaProduct,
+}:
+mkJetBrainsAvaloniaProduct {
+  pname = "dottrace";
+  version = "2025.2.4";
+  desktopName = "dotTrace";
+  code = "DP";
+
+  sources = {
+    "x86_64-linux" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotTrace.linux-x64.2025.2.4.tar.gz";
+      hash = "sha256-EOytSRkz6nWUgqa1C2k+FxscPIwF3ukQ90pL6eFPJtw=";
+    };
+    "aarch64-linux" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotTrace.linux-arm64.2025.2.4.tar.gz";
+      hash = "sha256-fWP0d+OFsBeFqP10l+HJDs9vKpF0alzzSumlehfTsQQ=";
+    };
+
+    "x86_64-darwin" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotTrace.macos-x64.2025.2.4.dmg";
+      hash = "sha256-Xt25nlLu+5ZFl9Lv8bknDxtGZ/+q0GRoS8D2kjus71k=";
+    };
+    "aarch64-darwin" = {
+      url = "https://download.jetbrains.com/resharper/dotUltimate.2025.2.4/JetBrains.dotTrace.macos-arm64.2025.2.4.dmg";
+      hash = "sha256-myiXttfWJ3tkbFfprehbxr10QAdENwq0L68bw+S4DdY=";
+    };
+  };
+
+  iconHolder = "JetBrains.dotTrace.Home.Shell.exe";
+
+  executables = [
+    "dotTrace"
+    "dotTraceViewer"
+  ];
+
+  meta = {
+    homepage = "https://www.jetbrains.com/profiler";
+    description = ".NET Performance Profiler";
+    maintainers = with lib.maintainers; [ js6pak ];
+  };
+}
diff --git a/pkgs/by-name/do/dotultimate/package.nix b/pkgs/by-name/do/dotultimate/package.nix
new file mode 100644
index 000000000000..53d6cfa762d1
--- /dev/null
+++ b/pkgs/by-name/do/dotultimate/package.nix
@@ -0,0 +1,271 @@
+{
+  stdenv,
+  lib,
+  symlinkJoin,
+  newScope,
+  fetchurl,
+  undmg,
+  copyDesktopItems,
+  makeDesktopItem,
+
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
+
+  autoPatchelfHook,
+  makeWrapper,
+  wrapGAppsHook3,
+  dotnetCorePackages,
+  extract-dotnet-resources,
+  icoutils,
+
+  libX11,
+  libXrandr,
+  libXext,
+  libXi,
+  libXcursor,
+  libSM,
+  libICE,
+  gtk3,
+  libGL,
+  vulkan-loader,
+}:
+let
+  jetBrainsPlatformMap = {
+    "x86_64-linux" = "linux";
+    "aarch64-linux" = "linuxARM64";
+
+    "x86_64-darwin" = "mac";
+    "aarch64-darwin" = "macARM64";
+
+    "i686-windows" = "windows";
+    "x86_64-windows" = "windows64";
+    "aarch64-windows" = "windowsARM64";
+  };
+
+  systemToJetBrainsPlatform =
+    system: jetBrainsPlatformMap.${system} or (throw "Unsupported system: ${system}");
+
+  # These are the same as dotnet rids for everything except macos, for some reason
+  jetBrainsRuntimeIdentifierMap = {
+    "x86_64-linux" = "linux-x64";
+    "aarch64-linux" = "linux-arm64";
+    "x86_64-darwin" = "macos-x64";
+    "aarch64-darwin" = "macos-arm64";
+    "x86_64-windows" = "win-x64";
+    "aarch64-windows" = "win-arm64";
+    "i686-windows" = "win-x86";
+  };
+
+  systemToJetBrainsRid =
+    system: jetBrainsRuntimeIdentifierMap.${system} or (throw "unsupported platform ${system}");
+
+  inherit (stdenv.hostPlatform) system;
+
+  # A lot of these are loaded opportunistically, so provide all of them to be safe
+  avaloniaDependencies = [
+    # https://github.com/AvaloniaUI/Avalonia/blob/11.0.11/src/Avalonia.X11/XLib.cs
+    libX11
+    libXrandr
+    libXext
+    libXi
+    libXcursor
+
+    # https://github.com/AvaloniaUI/Avalonia/blob/11.0.11/src/Avalonia.X11/SMLib.cs
+    libSM
+
+    # https://github.com/AvaloniaUI/Avalonia/blob/11.0.11/src/Avalonia.X11/ICELib.cs
+    libICE
+
+    # https://github.com/AvaloniaUI/Avalonia/blob/11.0.11/src/Avalonia.X11/NativeDialogs/Gtk.cs
+    gtk3
+
+    # https://github.com/AvaloniaUI/Avalonia/blob/11.0.11/src/Avalonia.X11/Glx/Glx.cs#L50
+    libGL
+
+    # https://github.com/AvaloniaUI/Avalonia/blob/11.0.11/src/Avalonia.X11/Vulkan/VulkanSupport.cs#L15
+    vulkan-loader
+  ];
+
+  mkJetBrainsAvaloniaProduct =
+    {
+      pname,
+      version,
+      desktopName,
+      code,
+      sources,
+      dotnet-runtime ? dotnetCorePackages.runtime_8_0,
+      iconHolder,
+      executables ? [ desktopName ],
+      meta,
+    }:
+    stdenv.mkDerivation (finalAttrs: {
+      inherit pname version;
+
+      src = fetchurl (sources.${system} or (throw "Unsupported system: ${system}"));
+
+      nativeBuildInputs =
+        lib.optionals stdenv.hostPlatform.isLinux [
+          autoPatchelfHook
+          makeWrapper
+          wrapGAppsHook3
+          copyDesktopItems
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];
+
+      buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ dotnet-runtime ];
+
+      dontFixup = stdenv.hostPlatform.isDarwin;
+
+      postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+        local dotnet_path="${systemToJetBrainsRid system}/dotnet"
+        local dotnet_version="$(basename "$dotnet_path"/shared/Microsoft.NETCore.App/* | cut -d. -f1-2)"
+        local nix_dotnet_version="${lib.versions.majorMinor (lib.getVersion dotnet-runtime)}"
+        if [[ "$dotnet_version" != "$nix_dotnet_version" ]]; then
+          echo "Provided dotnet runtime version ($nix_dotnet_version) doesn't match the embedded one ($dotnet_version)"
+          exit 1
+        fi
+
+        # Remove the embedded dotnet runtime so we can use our own
+        rm -rf "$dotnet_path"
+      '';
+
+      installPhase = ''
+        runHook preInstall
+      ''
+      + (
+        if stdenv.hostPlatform.isDarwin then
+          ''
+            mkdir -p "$out/Applications/${desktopName}.app"
+            cp -r ./* "$out/Applications/${desktopName}.app"
+
+            mkdir -p "$out/bin"
+            ${lib.concatMapStringsSep "\n" (executable: ''
+              ln -s "$out/Applications/${desktopName}.app/Contents/DotFiles/${systemToJetBrainsRid system}/${executable}" "$out/bin/${executable}"
+            '') executables}
+          ''
+        else
+          ''
+            mkdir -p $out/{bin,lib/$pname}
+            cp -a . $out/lib/$pname
+
+            ${lib.getExe extract-dotnet-resources} "${iconHolder}" "*/ProductIcon"
+            ${lib.getExe' icoutils "icotool"} -x */ProductIcon
+            for f in ProductIcon_*.png; do
+              res=$(basename "$f" | cut -d "_" -f3 | cut -d "x" -f1-2)
+              install -vD "$f" "$out/share/icons/hicolor/$res/apps/$pname.png"
+            done
+          ''
+      )
+      + ''
+        runHook postInstall
+      '';
+
+      dontWrapGApps = true;
+
+      fixupPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
+        runHook preFixup
+
+        wrapDotnetProgram() {
+            makeWrapper "$1" "$2" \
+                --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath avaloniaDependencies}" \
+                --set DOTNET_ROOT "${dotnet-runtime}/share/dotnet" \
+                --prefix PATH : "${dotnet-runtime}/bin" \
+                "''${gappsWrapperArgs[@]}" \
+                "''${makeWrapperArgs[@]}"
+        }
+
+        ${lib.concatMapStringsSep "\n" (executable: ''
+          wrapDotnetProgram "$out/lib/$pname/${systemToJetBrainsRid system}/${executable}" "$out/bin/${executable}"
+        '') executables}
+
+        runHook postFixup
+      '';
+
+      desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+        (makeDesktopItem {
+          name = finalAttrs.pname;
+          exec = finalAttrs.meta.mainProgram;
+          inherit desktopName;
+          categories = [ "Development" ];
+          icon = finalAttrs.pname;
+          startupWMClass = "JetBrains ${desktopName}";
+        })
+      ];
+
+      meta = {
+        license = lib.licenses.unfree;
+        mainProgram = builtins.head executables;
+        sourceProvenance = with lib.sourceTypes; [
+          binaryNativeCode
+          binaryBytecode
+        ];
+        platforms = builtins.attrNames sources;
+      }
+      // meta;
+
+      passthru.updateScript = writeShellScript "update-${finalAttrs.pname}" ''
+        set -eu -o pipefail
+        PATH="$PATH:${
+          lib.makeBinPath [
+            curl
+            jq
+            common-updater-scripts
+          ]
+        }"
+
+        latest_release=$(curl -s 'https://data.services.jetbrains.com/products/releases?code=${code}&latest=true&type=release' | jq -r '.${code}[0]')
+        version=$(jq -r '.version' <<< "$latest_release")
+
+        function update_system() {
+          local system="$1"
+          local jetbrains_platform="$2"
+
+          local download=$(jq -r ".downloads[\"$jetbrains_platform\"]" <<< "$latest_release")
+          local download_url=$(jq -r '.link' <<< "$download")
+          local download_hash=$(curl -s "$(jq -r ".checksumLink" <<< "$download")" | cut -d ' ' -f1)
+
+          download_hash="$(nix hash convert --to sri --hash-algo sha256 "$download_hash")"
+
+          update-source-version "$UPDATE_NIX_ATTR_PATH" "$version" "$download_hash" "$download_url" \
+            --system="$system" --ignore-same-version
+        }
+
+        ${lib.concatMapStringsSep "\n" (
+          system:
+          "update_system ${
+            lib.escapeShellArgs [
+              system
+              (systemToJetBrainsPlatform system)
+            ]
+          }"
+        ) finalAttrs.meta.platforms}
+      '';
+    });
+
+  callPackage = newScope { inherit mkJetBrainsAvaloniaProduct; };
+in
+symlinkJoin rec {
+  name = "dotultimate";
+
+  dotmemory = callPackage ./dotmemory.nix { };
+  dottrace = callPackage ./dottrace.nix { };
+
+  paths = [
+    dotmemory
+    dottrace
+  ];
+
+  passthru.updateScript = writeShellScript "update-dotultimate" (
+    lib.concatMapStringsSep "\n" (
+      pkg: ''UPDATE_NIX_ATTR_PATH="$UPDATE_NIX_ATTR_PATH.${pkg.pname}" ${pkg.passthru.updateScript}''
+    ) paths
+  );
+
+  meta = {
+    homepage = "https://www.jetbrains.com/dotultimate";
+    description = "All JetBrains .NET tools in one pack";
+    maintainers = with lib.maintainers; [ js6pak ];
+  };
+}
