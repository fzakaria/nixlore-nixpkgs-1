From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nwg-dock-hyprland: move to pkgs/by-name
Date: Thu, 07 Nov 2024 05:42:52 +0000
Message-ID: <354142.patch.f644364e7f8b@nixpkgs.nixlore.dev>
In-Reply-To: <354142@nixpkgs.nixlore.dev>
References: <354142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354142/commits/f644364e7f8b029a85ba7c85eab148c76c734cda
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/nwg-dock-hyprland/default.nix        | 41 -------------------
 pkgs/by-name/nw/nwg-dock-hyprland/package.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/nwg-dock-hyprland/default.nix
 create mode 100644 pkgs/by-name/nw/nwg-dock-hyprland/package.nix

diff --git a/pkgs/applications/misc/nwg-dock-hyprland/default.nix b/pkgs/applications/misc/nwg-dock-hyprland/default.nix
deleted file mode 100644
index 34bbf45e8ebd..000000000000
--- a/pkgs/applications/misc/nwg-dock-hyprland/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, pkg-config
-, wrapGAppsHook3
-, gtk-layer-shell
-}:
-
-buildGoModule rec {
-  pname = "nwg-dock-hyprland";
-  version = "0.2.2";
-
-  src = fetchFromGitHub {
-    owner = "nwg-piotr";
-    repo = "nwg-dock-hyprland";
-    rev = "v${version}";
-    hash = "sha256-iamDOQcQJRdFVnwffWPIXHlY0J4orfrEbfLzaoeV+KM=";
-  };
-
-  vendorHash = "sha256-cZ5w7B8bi0faOVWoQ6eeW5ejCZJgnNB91DQalC75mPo=";
-
-  ldflags = [ "-s" "-w" ];
-
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
-  buildInputs = [ gtk-layer-shell ];
-
-  postInstall = ''
-    install -d $out/share/nwg-dock-hyprland
-    cp -r images $out/share/nwg-dock-hyprland/images
-    install -Dm644 config/style.css $out/share/nwg-dock-hyprland/style.css
-  '';
-
-  meta = {
-    description = "GTK3-based dock for Hyprland";
-    mainProgram = "nwg-dock-hyprland";
-    homepage = "https://github.com/nwg-piotr/nwg-dock-hyprland";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aleksana ];
-  };
-}
diff --git a/pkgs/by-name/nw/nwg-dock-hyprland/package.nix b/pkgs/by-name/nw/nwg-dock-hyprland/package.nix
new file mode 100644
index 000000000000..34bbf45e8ebd
--- /dev/null
+++ b/pkgs/by-name/nw/nwg-dock-hyprland/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, wrapGAppsHook3
+, gtk-layer-shell
+}:
+
+buildGoModule rec {
+  pname = "nwg-dock-hyprland";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "nwg-piotr";
+    repo = "nwg-dock-hyprland";
+    rev = "v${version}";
+    hash = "sha256-iamDOQcQJRdFVnwffWPIXHlY0J4orfrEbfLzaoeV+KM=";
+  };
+
+  vendorHash = "sha256-cZ5w7B8bi0faOVWoQ6eeW5ejCZJgnNB91DQalC75mPo=";
+
+  ldflags = [ "-s" "-w" ];
+
+  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
+  buildInputs = [ gtk-layer-shell ];
+
+  postInstall = ''
+    install -d $out/share/nwg-dock-hyprland
+    cp -r images $out/share/nwg-dock-hyprland/images
+    install -Dm644 config/style.css $out/share/nwg-dock-hyprland/style.css
+  '';
+
+  meta = {
+    description = "GTK3-based dock for Hyprland";
+    mainProgram = "nwg-dock-hyprland";
+    homepage = "https://github.com/nwg-piotr/nwg-dock-hyprland";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ff8d0027675..9063b154cf79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30970,8 +30970,6 @@ with pkgs;
 
   nwg-dock = callPackage ../applications/misc/nwg-dock { };
 
-  nwg-dock-hyprland = callPackage ../applications/misc/nwg-dock-hyprland { };
-
   nwg-launchers = callPackage ../applications/misc/nwg-launchers { };
 
   nwg-look = callPackage ../applications/misc/nwg-look { };
