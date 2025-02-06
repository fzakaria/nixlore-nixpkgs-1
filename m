From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rke2_1_32: init at 1.32.1+rke2r1
Date: Thu, 06 Feb 2025 14:01:11 +0000
Message-ID: <379844.patch.36cb383f9006@nixpkgs.nixlore.dev>
In-Reply-To: <379844@nixpkgs.nixlore.dev>
References: <379844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379844/commits/36cb383f9006f23014db423e924e9bcb78866793
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.32.1%2Brke2r1

Additionally, rke2_latest now is an alias to rke2_1_32, as both are the
same package.
---
 .../networking/cluster/rke2/1_32/versions.nix      | 11 +++++++++++
 .../networking/cluster/rke2/default.nix            |  8 +++++---
 .../networking/cluster/rke2/latest/versions.nix    | 14 --------------
 pkgs/top-level/all-packages.nix                    |  1 +
 4 files changed, 17 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/applications/networking/cluster/rke2/1_32/versions.nix
 delete mode 100644 pkgs/applications/networking/cluster/rke2/latest/versions.nix

diff --git a/pkgs/applications/networking/cluster/rke2/1_32/versions.nix b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
new file mode 100644
index 000000000000..a0ffa83fe29b
--- /dev/null
+++ b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
@@ -0,0 +1,11 @@
+{
+  rke2Version = "1.32.1+rke2r1";
+  rke2Commit = "c0f7be4407cf2c437cacfe735e5c943e827f2ff8";
+  rke2TarballHash = "sha256-clZpTnMnj2PRDDYz7+r11RlyX2ExwsE1Tmdt3/kUmtE=";
+  rke2VendorHash = "sha256-aIB2fRkccx5fXMnFxZ+tirXp5gg8o/h/a6Lgc+EG4L4=";
+  k8sImageTag = "v1.32.1-rke2r1-build20250115";
+  etcdVersion = "v3.5.16-k3s1-build20241106";
+  pauseVersion = "3.6";
+  ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
+  dockerizedVersion = "v1.32.1-rke2r1";
+}
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 509c8764813b..264770a242af 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -35,15 +35,17 @@ rec {
     }
   ) extraArgs;
 
-  rke2_latest = common (
-    (import ./latest/versions.nix)
+  rke2_1_32 = common (
+    (import ./1_32/versions.nix)
     // {
       updateScript = [
         ./update-script.sh
-        "latest"
+        "32"
       ];
     }
   ) extraArgs;
 
+  # Automatically set by update script
   rke2_stable = rke2_1_31;
+  rke2_latest = rke2_1_32;
 }
diff --git a/pkgs/applications/networking/cluster/rke2/latest/versions.nix b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
deleted file mode 100644
index dbc5553c3995..000000000000
--- a/pkgs/applications/networking/cluster/rke2/latest/versions.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  rke2Version = "1.32.1+rke2r1";
-  rke2Commit = "c0f7be4407cf2c437cacfe735e5c943e827f2ff8";
-  rke2TarballHash = "sha256-clZpTnMnj2PRDDYz7+r11RlyX2ExwsE1Tmdt3/kUmtE=";
-  rke2VendorHash = "sha256-aIB2fRkccx5fXMnFxZ+tirXp5gg8o/h/a6Lgc+EG4L4=";
-  k8sVersion = "v1.32.1";
-  k8sImageTag = "v1.32.1-rke2r1-build20250115";
-  etcdVersion = "v3.5.16-k3s1-build20241106";
-  pauseVersion = "3.6";
-  ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
-  dockerizedVersion = "v1.32.1-rke2r1";
-  golangVersion = "go1.23.4";
-  eol = "2026-02-28";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3508ef789e67..aceca5399806 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15000,6 +15000,7 @@ with pkgs;
     rke2_1_29
     rke2_1_30
     rke2_1_31
+    rke2_1_32
     rke2_stable
     rke2_latest
     ;
