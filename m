From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cinny-desktop: migrate to pkgs/by-name, add ryand56 to maintainers
Date: Tue, 30 Jul 2024 12:23:43 +0000
Message-ID: <331078.patch.7ee29406613d@nixpkgs.nixlore.dev>
In-Reply-To: <331078@nixpkgs.nixlore.dev>
References: <331078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331078/commits/7ee29406613df8f7d7336d4e1df11f1b651a8b97
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinny-desktop/default.nix                 | 104 ------------------
 pkgs/by-name/ci/cinny-desktop/package.nix     | 104 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 104 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
 create mode 100644 pkgs/by-name/ci/cinny-desktop/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
deleted file mode 100644
index a7742b91e0c7..000000000000
--- a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{ lib
-, stdenv
-, darwin
-, fetchFromGitHub
-, rust
-, rustPlatform
-, cargo-tauri
-, cinny
-, copyDesktopItems
-, wrapGAppsHook3
-, pkg-config
-, openssl
-, dbus
-, glib
-, glib-networking
-, libayatana-appindicator
-, webkitgtk
-, makeDesktopItem
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cinny-desktop";
-  # We have to be using the same version as cinny-web or this isn't going to work.
-  version = "4.0.3";
-
-  src = fetchFromGitHub {
-    owner = "cinnyapp";
-    repo = "cinny-desktop";
-    rev = "v${version}";
-    hash = "sha256-05T/2e5+st+vGQuO8lRw6KWz3+Qiqd14dCPvayyz5mo=";
-  };
-
-  sourceRoot = "${src.name}/src-tauri";
-
-  cargoHash = "sha256-bM+V37PJAob/DA2jy2g69zUY99ZyZBzgO6djadbdiJw=";
-
-  postPatch = let
-    cinny' =
-      assert lib.assertMsg (cinny.version == version) "cinny.version (${cinny.version}) != cinny-desktop.version (${version})";
-      cinny;
-  in ''
-    substituteInPlace tauri.conf.json \
-      --replace '"distDir": "../cinny/dist",' '"distDir": "${cinny'}",'
-    substituteInPlace tauri.conf.json \
-      --replace '"cd cinny && npm run build"' '""'
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
-      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-  '';
-
-  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cargo tauri build --bundles app --target "${rust.envVars.rustHostPlatform}"
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -DT icons/128x128@2x.png $out/share/icons/hicolor/256x256@2/apps/cinny.png
-    install -DT icons/128x128.png $out/share/icons/hicolor/128x128/apps/cinny.png
-    install -DT icons/32x32.png $out/share/icons/hicolor/32x32/apps/cinny.png
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/Applications/"
-    cp -r "target/${rust.envVars.rustHostPlatform}/release/bundle/macos/Cinny.app" "$out/Applications/"
-    ln -sf "$out/Applications/Cinny.app/Contents/MacOS/Cinny" "$out/bin/cinny"
-  '';
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    wrapGAppsHook3
-    pkg-config
-    cargo-tauri
-  ];
-
-  buildInputs = [
-    openssl
-    dbus
-    glib
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    glib-networking
-    libayatana-appindicator
-    webkitgtk
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.DarwinTools
-    darwin.apple_sdk.frameworks.WebKit
-  ];
-
-  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
-    (makeDesktopItem {
-      name = "cinny";
-      exec = "cinny";
-      icon = "cinny";
-      desktopName = "Cinny";
-      comment = meta.description;
-      categories = [ "Network" "InstantMessaging" ];
-    })
-  ];
-
-  meta = {
-    description = "Yet another matrix client for desktop";
-    homepage = "https://github.com/cinnyapp/cinny-desktop";
-    maintainers = with lib.maintainers; [ qyriad ];
-    license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "cinny";
-  };
-}
diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
new file mode 100644
index 000000000000..80d21e621e3b
--- /dev/null
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -0,0 +1,104 @@
+{ lib
+, stdenv
+, darwin
+, fetchFromGitHub
+, rust
+, rustPlatform
+, cargo-tauri
+, cinny
+, copyDesktopItems
+, wrapGAppsHook3
+, pkg-config
+, openssl
+, dbus
+, glib
+, glib-networking
+, libayatana-appindicator
+, webkitgtk
+, makeDesktopItem
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cinny-desktop";
+  # We have to be using the same version as cinny-web or this isn't going to work.
+  version = "4.0.3";
+
+  src = fetchFromGitHub {
+    owner = "cinnyapp";
+    repo = "cinny-desktop";
+    rev = "v${version}";
+    hash = "sha256-05T/2e5+st+vGQuO8lRw6KWz3+Qiqd14dCPvayyz5mo=";
+  };
+
+  sourceRoot = "${src.name}/src-tauri";
+
+  cargoHash = "sha256-bM+V37PJAob/DA2jy2g69zUY99ZyZBzgO6djadbdiJw=";
+
+  postPatch = let
+    cinny' =
+      assert lib.assertMsg (cinny.version == version) "cinny.version (${cinny.version}) != cinny-desktop.version (${version})";
+      cinny;
+  in ''
+    substituteInPlace tauri.conf.json \
+      --replace '"distDir": "../cinny/dist",' '"distDir": "${cinny'}",'
+    substituteInPlace tauri.conf.json \
+      --replace '"cd cinny && npm run build"' '""'
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
+      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
+  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cargo tauri build --bundles app --target "${rust.envVars.rustHostPlatform}"
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -DT icons/128x128@2x.png $out/share/icons/hicolor/256x256@2/apps/cinny.png
+    install -DT icons/128x128.png $out/share/icons/hicolor/128x128/apps/cinny.png
+    install -DT icons/32x32.png $out/share/icons/hicolor/32x32/apps/cinny.png
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications/"
+    cp -r "target/${rust.envVars.rustHostPlatform}/release/bundle/macos/Cinny.app" "$out/Applications/"
+    ln -sf "$out/Applications/Cinny.app/Contents/MacOS/Cinny" "$out/bin/cinny"
+  '';
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    wrapGAppsHook3
+    pkg-config
+    cargo-tauri
+  ];
+
+  buildInputs = [
+    openssl
+    dbus
+    glib
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    libayatana-appindicator
+    webkitgtk
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+    darwin.apple_sdk.frameworks.WebKit
+  ];
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      name = "cinny";
+      exec = "cinny";
+      icon = "cinny";
+      desktopName = "Cinny";
+      comment = meta.description;
+      categories = [ "Network" "InstantMessaging" ];
+    })
+  ];
+
+  meta = {
+    description = "Yet another matrix client for desktop";
+    homepage = "https://github.com/cinnyapp/cinny-desktop";
+    maintainers = with lib.maintainers; [ qyriad ryand56 ];
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "cinny";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1b1859ae0fd..41c7ff7c090d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4468,8 +4468,6 @@ with pkgs;
 
   cht-sh = callPackage ../tools/misc/cht.sh { };
 
-  cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop { };
-
   ckbcomp = callPackage ../tools/X11/ckbcomp { };
 
   clac = callPackage ../tools/misc/clac { };
