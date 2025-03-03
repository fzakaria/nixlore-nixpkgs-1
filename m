From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] mdevctl: fix script dir location
Date: Mon, 03 Mar 2025 09:18:56 +0000
Message-ID: <386652.patch.44de687210be@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/44de687210bef4b8e8d18c4d20c0304d90a1f55b
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a3fff1098b16176c3524441265d3a7fedf9b8004)
---
 nixos/modules/programs/mdevctl.nix       |  5 +++--
 pkgs/by-name/md/mdevctl/package.nix      |  8 +++++++-
 pkgs/by-name/md/mdevctl/script-dir.patch | 13 +++++++++++++
 3 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/md/mdevctl/script-dir.patch

diff --git a/nixos/modules/programs/mdevctl.nix b/nixos/modules/programs/mdevctl.nix
index f967b7487b2a..e96aca9185ca 100644
--- a/nixos/modules/programs/mdevctl.nix
+++ b/nixos/modules/programs/mdevctl.nix
@@ -16,8 +16,9 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = with pkgs; [ mdevctl ];
 
-    environment.etc."mdevctl.d/scripts.d/notifiers/.keep".text = "";
-    environment.etc."mdevctl.d/scripts.d/callouts/.keep".text = "";
+    environment.etc."mdevctl.d/.keep".text = "";
+    environment.etc."mdevctl/scripts.d/notifiers/.keep".text = "";
+    environment.etc."mdevctl/scripts.d/callouts/.keep".text = "";
 
   };
 }
diff --git a/pkgs/by-name/md/mdevctl/package.nix b/pkgs/by-name/md/mdevctl/package.nix
index 5e10a5fd188e..194abe7b4c1d 100644
--- a/pkgs/by-name/md/mdevctl/package.nix
+++ b/pkgs/by-name/md/mdevctl/package.nix
@@ -15,7 +15,13 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-4K4NW3DOTtzZJ7Gg0mnRPr88YeqEjTtKX+C4P8i923E=";
   };
 
-  cargoHash = "sha256-hCqNy32uPLsKfUJqiG2DRcXfqdvlp4bCutQmt+FieXc=";
+  # https://github.com/mdevctl/mdevctl/issues/111
+  patches = [
+    ./script-dir.patch
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-xfrW7WiKBM9Hz49he/42z9gBrwZ3sKGH/u105hcyln0=";
 
   nativeBuildInputs = [
     docutils
diff --git a/pkgs/by-name/md/mdevctl/script-dir.patch b/pkgs/by-name/md/mdevctl/script-dir.patch
new file mode 100644
index 000000000000..0c2a3df2c5c2
--- /dev/null
+++ b/pkgs/by-name/md/mdevctl/script-dir.patch
@@ -0,0 +1,13 @@
+diff --git a/src/environment.rs b/src/environment.rs
+index 3db5933..f6da56c 100644
+--- a/src/environment.rs
++++ b/src/environment.rs
+@@ -35,7 +35,7 @@ pub trait Environment {
+     }
+ 
+     fn scripts_base(&self) -> PathBuf {
+-        self.root().join("usr/lib/mdevctl/scripts.d")
++        self.root().join("etc/mdevctl/scripts.d")
+     }
+ 
+     fn callout_dir(&self) -> PathBuf {
