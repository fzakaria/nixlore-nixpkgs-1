From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] libxml2_13: init
Date: Wed, 02 Jul 2025 10:03:07 +0000
Message-ID: <421740.patch.4c5c6be10f4c@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740/commits/4c5c6be10f4c5ecfb52e6b1d27b6c2f1f273f86f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix                |  1 +
 2 files changed, 19 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 9678d1124b02..71b433584a35 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -6,6 +6,24 @@
 
 let
   packages = {
+    libxml2_13 = callPackage ./common.nix {
+      version = "2.13.8";
+      src = fetchFromGitLab {
+        domain = "gitlab.gnome.org";
+        owner = "GNOME";
+        repo = "libxml2";
+        tag = "v${packages.libxml2_13.version}";
+        hash = "sha256-acemyYs1yRSTSLH7YCGxnQzrEDm8YPTK4HtisC36LsY=";
+      };
+      extraMeta = {
+        knownVulnerabilities = [
+          "CVE-2025-6021"
+        ];
+        maintainers = with lib.maintainers; [
+          gepbird
+        ];
+      };
+    };
     libxml2 = callPackage ./common.nix {
       version = "2.14.5";
       src = fetchFromGitLab {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d191c2df337f..422c103ad83f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8837,6 +8837,7 @@ with pkgs;
   libxkbcommon = libxkbcommon_8;
 
   inherit (callPackage ../development/libraries/libxml2 { })
+    libxml2_13
     libxml2
     ;
 
