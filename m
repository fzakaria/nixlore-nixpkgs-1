From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-launcher: init at 7.8.0
Date: Wed, 19 Jun 2024 21:04:14 +0000
Message-ID: <321115.patch.3a475e2006a7@nixpkgs.nixlore.dev>
In-Reply-To: <321115@nixpkgs.nixlore.dev>
References: <321115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321115/commits/3a475e2006a789193e4a19a0e108c298bade565c
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/parallel-launcher/fix-paths.patch      | 108 ++++++++++++++
 pkgs/by-name/pa/parallel-launcher/package.nix | 134 ++++++++++++++++++
 2 files changed, 242 insertions(+)
 create mode 100644 pkgs/by-name/pa/parallel-launcher/fix-paths.patch
 create mode 100644 pkgs/by-name/pa/parallel-launcher/package.nix

diff --git a/pkgs/by-name/pa/parallel-launcher/fix-paths.patch b/pkgs/by-name/pa/parallel-launcher/fix-paths.patch
new file mode 100644
index 000000000000..859cf3b4c53a
--- /dev/null
+++ b/pkgs/by-name/pa/parallel-launcher/fix-paths.patch
@@ -0,0 +1,108 @@
+diff --git a/src/core/retroarch.cpp b/src/core/retroarch.cpp
+index 9629fc7..cdeb94c 100644
+--- a/src/core/retroarch.cpp
++++ b/src/core/retroarch.cpp
+@@ -102,15 +102,12 @@ static void loadConfig( std::map<string, string> &configs ) {
+ 
+ 	const fs::path basePath = RetroArch::getBasePath();
+ 	configs["system_directory"] = (basePath / _NFS("system")).u8string();
+-	configs["libretro_directory"] = (basePath / _NFS("cores")).u8string();
++	configs["libretro_directory"] = "@coresDir@";
+ 	configs["savefile_directory"] = (basePath / _NFS("saves")).u8string();
+ 	configs["savestate_directory"] = (basePath / _NFS("states")).u8string();
+ 	configs["libretro_info_path"] = (basePath / _NFS("info")).u8string();
+ 	configs["log_dir"] = basePath.u8string();
+-#if defined(FLATPAK_VERSION)
+-	configs["assets_directory"] = "/app/share/libretro/assets/";
+-#elif defined(__linux__)
+-	configs["assets_directory"] = (BaseDir::data() / "retro-data" / "assets").u8string();
++  configs["assets_directory"] = "@assetsDir@";
+ 	configs["osk_overlay_directory"] = (BaseDir::data() / "retro-data" / "overlays" / "keyboards").u8string();
+ 	configs["overlay_directory"] = (BaseDir::data() / "retro-data" / "overlays").u8string();
+ 	configs["audio_filter_dir"] = (BaseDir::data() / "retro-data" / "filters" / "audio").u8string();
+@@ -120,11 +117,6 @@ static void loadConfig( std::map<string, string> &configs ) {
+ 	configs["recording_config_directory"] = (BaseDir::data() / "retro-data" / "records_config").u8string();
+ 	configs["recording_output_directory"] = (BaseDir::data() / "retro-data" / "records").u8string();
+ 	configs["screenshot_directory"] = (BaseDir::data() / "retro-data" / "screenshots").u8string();
+-#elif defined(__APPLE__)
+-	configs["assets_directory"] = (BaseDir::home() / "Library" / "Application Support" / "RetroArch" / "assets").u8string();
+-#else
+-	configs["assets_directory"] = (BaseDir::data() / L"retroarch" / L"assets").u8string();
+-#endif
+ }
+ 
+ static void saveConfig( [[maybe_unused]] const std::map<string,string> &configs ) {
+@@ -942,7 +934,7 @@ fs::path RetroArch::getBasePath() {
+ }
+ 
+ fs::path RetroArch::getCorePath() {
+-	return RetroArch::getBasePath() / _NFS("cores");
++	return "@coresDir@";
+ }
+ 
+ fs::path RetroArch::getConfigPath() {
+@@ -950,15 +942,7 @@ fs::path RetroArch::getConfigPath() {
+ }
+ 
+ fs::path RetroArch::getExePath() {
+-#if defined(_WIN32)
+-	return BaseDir::data() / L"retroarch" / L"RetroArch.exe";
+-#elif defined(__APPLE__)
+-	return BaseDir::data() / "retroarch" / "RetroArch.app";
+-#elif defined(FLATPAK_VERSION)
+-	return BaseDir::program() / "retroarch";
+-#else
+-	return BaseDir::data() / "appimage" / "RetroArch-Linux-x86_64.AppImage";
+-#endif
++  return "@exePath@";
+ }
+ 
+ fs::path RetroArch::getTemporaryRomPath() {
+diff --git a/src/main.cpp b/src/main.cpp
+index d181f02..27e9c24 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -198,23 +198,7 @@ int main( int argc, char **argv ) {
+ 
+ 	QTranslator translations;
+ 	loadTranslations( translations, {
+-#ifdef __linux__
+-#if defined(FLATPAK_VERSION)
+-		fs::path( "/app/share/parallel-launcher/translations/" )
+-#elif defined(DEBUG)
+-		BaseDir::program() / "lang",
+-		fs::path( "/usr/local/share/parallel-launcher/translations/" ),
+-		fs::path( "/usr/share/parallel-launcher/translations/" )
+-#else
+-		fs::path( "/usr/share/parallel-launcher/translations/" ),
+-		fs::path( "/usr/local/share/parallel-launcher/translations/" ),
+-		BaseDir::program() / "lang"
+-#endif
+-#elif __APPLE__
+-		BaseDir::program().parent_path() / "Resources" / "translations"
+-#else
+-		BaseDir::program() / L"translations"
+-#endif
+# This is absolutely horrible, but there's no real way to do it otherwise
++     fs::read_symlink( "/proc/self/exe" ).parent_path().parent_path() / "share/parallel-launcher/translations"
+ 	});
+ 	app.installTranslator( &translations );
+ 
+diff --git a/src/polyfill/base-directory.cpp b/src/polyfill/base-directory.cpp
+index 720a754..8a58253 100644
+--- a/src/polyfill/base-directory.cpp
++++ b/src/polyfill/base-directory.cpp
+@@ -131,11 +131,7 @@ static Locations getLocations() {
+ 		xdg( "XDG_CACHE_HOME", home, ".cache" ) / APP_NAME,
+ 		fs::temp_directory_path() / APP_NAME,
+ 		fs::read_symlink( "/proc/self/exe" ).parent_path(),
+-#if defined(FLATPAK_VERSION)
+-		fs::path( "/app/share/parallel-launcher" )
+-#elif defined(__linux__)
+-		fs::path( "/usr/share/parallel-launcher" )
+-#endif
+# This is absolutely horrible, but there's no real way to do it otherwise
++     fs::read_symlink( "/proc/self/exe" ).parent_path().parent_path() / "share/parallel-launcher"
+ 	};
+ }
+ #endif
diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
new file mode 100644
index 000000000000..bb13d609dd2f
--- /dev/null
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  replaceVars,
+
+  retroarch,
+  libretro,
+  retroarch-assets,
+
+  qt5,
+  SDL2,
+  discord-rpc,
+  libgcrypt,
+  sqlite,
+  boost,
+  apple-sdk_11,
+}:
+let
+  # Converts a version string like x.y.z to vx.y-z
+  reformatVersion = v:
+    let
+      versionParts = lib.splitVersion v;
+    in
+    "v${lib.concatStringsSep "." (lib.init versionParts)}-${lib.last versionParts}";
+
+  parallel-n64-next = libretro.parallel-n64.overrideAttrs (final: prev: {
+    pname = "libretro-parallel-n64-next";
+    version = "2.19.0";
+
+    src = fetchFromGitLab {
+      owner = "parallel-launcher";
+      repo = "parallel-n64";
+      rev = reformatVersion final.version;
+      hash = "sha256-I+wYurK27aORCkGY6Yz2aJvOjI8aXTR4F9tN6mLPQ6U=";
+    };
+
+    postInstall =
+      let
+        suffix = stdenv.hostPlatform.extensions.sharedLibrary;
+      in
+      ''
+        (cd $out/lib/retroarch/cores/; mv parallel_n64_libretro${suffix} parallel_n64_next_libretro${suffix})
+      '';
+  });
+
+  retroarch' = retroarch.override {
+    cores = with libretro; [
+      mupen64plus
+      parallel-n64-next
+    ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "parallel-launcher";
+  version = "7.8.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "parallel-launcher";
+    repo = "parallel-launcher";
+    rev = reformatVersion finalAttrs.version;
+    hash = "sha256-V8YcOuc+HEuyJLbt/95f8HYmz29Hnhx7FRr8fzLTnso=";
+  };
+
+  patches = [
+    (replaceVars ./fix-paths.patch {
+      coresDir = "${retroarch'}/lib/retroarch/cores";
+      assetsDir = "${retroarch-assets}/share/retroarch/assets";
+      exePath = lib.getExe retroarch';
+    })
+  ];
+
+  nativeBuildInputs = with qt5; [
+    wrapQtAppsHook
+    qttools
+    qmake
+  ];
+
+  buildInputs =
+    [
+      SDL2
+      discord-rpc
+      libgcrypt
+      sqlite
+      qt5.qtbase
+      qt5.qtsvg
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      boost
+      apple-sdk_11
+    ];
+
+  # The Flatpak version disallows Parallel Launcher from downloading RetroArch by itself
+  qmakeFlags = [ "CONFIG+=flatpak-version" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # Taken from pkg/arch/PKGBUILD
+    install -D parallel-launcher -t $out/bin/
+    install -D ca.parallel_launcher.ParallelLauncher.desktop -t $out/share/applications/
+    install -D ca.parallel_launcher.ParallelLauncher.metainfo.xml -t $out/share/metainfo/
+    install -D data/appicon.svg $out/share/icons/hicolor/scalable/apps/ca.parallel_launcher.ParallelLauncher.svg
+    install -D bps-mime.xml parallel-launcher-{lsjs,sdl-relay} -t $out/share/parallel-launcher/
+    install -D lang/* -t $out/share/parallel-launcher/translations/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Modern N64 Emulator";
+    longDescription = ''
+      Parallel Launcher is an emulator launcher that aims to make playing N64 games,
+      both retail and homebrew, as simple and as accessible as possible. Parallel
+      Launcher uses the RetroArch emulator, but replaces its confusing menus and
+      controller setup with a much simpler user interface. It also features optional
+      integration with romhacking.com.
+    '';
+    homepage = "https://parallel-launcher.ca";
+    changelog = "https://gitlab.com/parallel-launcher/parallel-launcher/-/releases/${finalAttrs.src.rev}";
+
+    # See pkg/arch/PKGBUILD - only x86_64 is supported
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "x86_64-windows"
+    ];
+
+    license = with lib.licenses; [ gpl3Plus ]; # See pkg/deb/copyright
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "parallel-launcher";
+  };
+})
