From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdevctl: fix script dir location
Date: Tue, 18 Feb 2025 14:03:07 +0000
Message-ID: <383111.patch.a3fff1098b16@nixpkgs.nixlore.dev>
In-Reply-To: <383111@nixpkgs.nixlore.dev>
References: <383111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383111/commits/a3fff1098b16176c3524441265d3a7fedf9b8004
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mdevctl.nix       |  5 +++--
 pkgs/by-name/md/mdevctl/package.nix      |  5 +++++
 pkgs/by-name/md/mdevctl/script-dir.patch | 13 +++++++++++++
 3 files changed, 21 insertions(+), 2 deletions(-)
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
index 616293be2e46..194abe7b4c1d 100644
--- a/pkgs/by-name/md/mdevctl/package.nix
+++ b/pkgs/by-name/md/mdevctl/package.nix
@@ -15,6 +15,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-4K4NW3DOTtzZJ7Gg0mnRPr88YeqEjTtKX+C4P8i923E=";
   };
 
+  # https://github.com/mdevctl/mdevctl/issues/111
+  patches = [
+    ./script-dir.patch
+  ];
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-xfrW7WiKBM9Hz49he/42z9gBrwZ3sKGH/u105hcyln0=";
 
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
