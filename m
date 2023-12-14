From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyprland-autoname-workspaces: migrate to by-name
Date: Thu, 14 Dec 2023 02:23:28 +0000
Message-ID: <274122.patch.084dc06dac08@nixpkgs.nixlore.dev>
In-Reply-To: <274122@nixpkgs.nixlore.dev>
References: <274122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274122/commits/084dc06dac083f5f78a756336e91a7424f339419
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprland-autoname-workspaces/default.nix  | 27 -------------------
 .../hyprland-autoname-workspaces/package.nix  | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/misc/hyprland-autoname-workspaces/default.nix
 create mode 100644 pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix

diff --git a/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix b/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix
deleted file mode 100644
index 0798aadf2f7a..000000000000
--- a/pkgs/applications/misc/hyprland-autoname-workspaces/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hyprland-autoname-workspaces";
-  version = "1.1.11";
-
-  src = fetchFromGitHub {
-    owner = "hyprland-community";
-    repo = "hyprland-autoname-workspaces";
-    rev = version;
-    hash = "sha256-x9MXp2MZtrnVI3W+6xo34uUHuRnpVeXS+3vbyti1p24=";
-  };
-
-  cargoHash = "sha256-mSUtFZvq5+rumefJ6I9C6YzRzu64oJ/bTwaa+rrFlL4=";
-
-  meta = with lib; {
-    description = "Automatically rename workspaces with icons of started applications";
-    homepage = "https://github.com/hyprland-community/hyprland-autoname-workspaces";
-    license = licenses.isc;
-    maintainers = with maintainers; [ donovanglover ];
-    mainProgram = "hyprland-autoname-workspaces";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
new file mode 100644
index 000000000000..0798aadf2f7a
--- /dev/null
+++ b/pkgs/by-name/hy/hyprland-autoname-workspaces/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hyprland-autoname-workspaces";
+  version = "1.1.11";
+
+  src = fetchFromGitHub {
+    owner = "hyprland-community";
+    repo = "hyprland-autoname-workspaces";
+    rev = version;
+    hash = "sha256-x9MXp2MZtrnVI3W+6xo34uUHuRnpVeXS+3vbyti1p24=";
+  };
+
+  cargoHash = "sha256-mSUtFZvq5+rumefJ6I9C6YzRzu64oJ/bTwaa+rrFlL4=";
+
+  meta = with lib; {
+    description = "Automatically rename workspaces with icons of started applications";
+    homepage = "https://github.com/hyprland-community/hyprland-autoname-workspaces";
+    license = licenses.isc;
+    maintainers = with maintainers; [ donovanglover ];
+    mainProgram = "hyprland-autoname-workspaces";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd2434bcb4df..b1eb8ac4125b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5711,8 +5711,6 @@ with pkgs;
     udis86 = callPackage ../applications/window-managers/hyprwm/hyprland/udis86.nix { };
   };
 
-  hyprland-autoname-workspaces = callPackage ../applications/misc/hyprland-autoname-workspaces { };
-
   hyprland-per-window-layout = callPackage ../tools/wayland/hyprland-per-window-layout { };
 
   hyprland-protocols = callPackage ../applications/window-managers/hyprwm/hyprland-protocols { };
