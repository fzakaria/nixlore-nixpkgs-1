From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {hyprgui, hyprlauncher, hyprwall}: remove package
Date: Fri, 27 Dec 2024 11:53:54 +0000
Message-ID: <368524.patch.765b524bac96@nixpkgs.nixlore.dev>
In-Reply-To: <368524@nixpkgs.nixlore.dev>
References: <368524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368524/commits/765b524bac96fb369931d64b38f5fdf2b3e6ef36
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprgui/package.nix      | 59 ------------------------
 pkgs/by-name/hy/hyprlauncher/package.nix | 47 -------------------
 pkgs/by-name/hy/hyprwall/package.nix     | 54 ----------------------
 pkgs/top-level/aliases.nix               |  3 ++
 4 files changed, 3 insertions(+), 160 deletions(-)
 delete mode 100644 pkgs/by-name/hy/hyprgui/package.nix
 delete mode 100644 pkgs/by-name/hy/hyprlauncher/package.nix
 delete mode 100644 pkgs/by-name/hy/hyprwall/package.nix

diff --git a/pkgs/by-name/hy/hyprgui/package.nix b/pkgs/by-name/hy/hyprgui/package.nix
deleted file mode 100644
index 5e95b6cd1925..000000000000
--- a/pkgs/by-name/hy/hyprgui/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  glib,
-  pango,
-  cairo,
-  gtk4,
-  wrapGAppsHook4,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hyprgui";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "hyprutils";
-    repo = "hyprgui";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-akV83bvPuSJUleP0mDcnAR1KFegOXyoKSD0CVyNDJmc=";
-  };
-
-  cargoHash = "sha256-SBI2Gk4FImGw8169xIV8L0fbfcKzn6PqvLg6XxbpurI=";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    glib
-    cairo
-    pango
-    gtk4
-  ];
-
-  prePatch = ''
-    substituteInPlace hyprgui.desktop \
-    --replace-fail "/usr/bin/" ""
-  '';
-
-  postInstall = ''
-    install -Dm644 -t $out/usr/share/icons hyprgui.png
-    install -Dm644 -t $out/usr/share/applications hyprgui.desktop
-    install -Dm644 -t $out/usr/share/licenses/${pname} LICENSE
-  '';
-
-  meta = {
-    description = "GUI for configuring Hyprland written in Rust";
-    homepage = "https://github.com/hyprutils/hyprgui";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ fccapria ];
-    badPlatforms = lib.platforms.darwin;
-    mainProgram = "hyprgui";
-  };
-}
diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
deleted file mode 100644
index 343a7b5da876..000000000000
--- a/pkgs/by-name/hy/hyprlauncher/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  glib,
-  pango,
-  gtk4,
-  gtk4-layer-shell,
-  wrapGAppsHook4,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hyprlauncher";
-  version = "0.2.8";
-
-  src = fetchFromGitHub {
-    owner = "hyprutils";
-    repo = "hyprlauncher";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-+CFMGWK7W8BWIY2Xg4P7VLYQ7wQmmmjGSM5Rzq8yMSY=";
-  };
-
-  cargoHash = "sha256-epvUpsWkkJqWuUjsbHQaHMcBkDc06ke56I/5/QEag/g=";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook4
-  ];
-  buildInputs = [
-    glib
-    pango
-    gtk4
-    gtk4-layer-shell
-  ];
-
-  meta = {
-    description = "GUI for launching applications, written in Rust";
-    homepage = "https://github.com/hyprutils/hyprlauncher";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ arminius-smh ];
-    platforms = lib.platforms.linux;
-    mainProgram = "hyprlauncher";
-  };
-}
diff --git a/pkgs/by-name/hy/hyprwall/package.nix b/pkgs/by-name/hy/hyprwall/package.nix
deleted file mode 100644
index 712f727a5971..000000000000
--- a/pkgs/by-name/hy/hyprwall/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-
-  pkg-config,
-  glib,
-  pango,
-  gtk3,
-  wrapGAppsHook4,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hyprwall";
-  version = "0.1.9";
-
-  src = fetchFromGitHub {
-    owner = "hyprutils";
-    repo = "hyprwall";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-A4lOEO7xKdKCUGv0scrGlwgkM8ekAWErzaN1DdgMMlA=";
-  };
-
-  cargoHash = "sha256-ZyVHkQGv+THb2cAHH3V8nb3x9ZmpoSdR8CV7AiWQ8as=";
-
-  nativeBuildInputs = [
-    pkg-config
-    glib
-    pango
-    wrapGAppsHook4
-  ];
-
-  # Required in build process, prevents gdk-sys build error.
-  buildInputs = [
-    gtk3
-  ];
-
-  postInstall = ''
-    install -Dm644 hyprwall.desktop -t $out/share/applications
-    install -Dm644 hyprwall.png -t $out/share/pixmaps
-    substituteInPlace "$out/share/applications/hyprwall.desktop" \
-      --replace-fail 'Exec=/usr/bin/hyprwall' "Exec=hyprwall"
-  '';
-
-  meta = {
-    description = "GUI for setting wallpapers with hyprpaper";
-    homepage = "https://github.com/hyprutils/hyprwall";
-    changelog = "https://github.com/hyprutils/hyprwall/releases/tag/v${version}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ genga898 ];
-    mainProgram = "hyprwall";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8bcab1c543e9..9780c04cbc4a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -550,6 +550,9 @@ mapAliases {
   ht-rust = throw "'ht-rust' has been renamed to/replaced by 'xh'"; # Converted to throw 2024-10-17
   hydra_unstable = hydra; # Added 2024-08-22
   hydron = throw "hydron has been removed as the project has been archived upstream since 2022 and is affected by a severe remote code execution vulnerability";
+  hyprgui = throw "hyprgui has been removed as the repository is deleted"; # Added 2024-12-27
+  hyprlauncher = throw "hyprlauncher has been removed as the repository is deleted"; # Added 2024-12-27
+  hyprwall = throw "hyprwall has been removed as the repository is deleted"; # Added 2024-12-27
 
 
   ### I ###
