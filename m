From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] libxml2_13: freeze update script
Date: Wed, 02 Jul 2025 10:03:08 +0000
Message-ID: <421740.patch.dbdc8ca8f473@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740/commits/dbdc8ca8f473fde09b3b908ce000a4b055aca228
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix  | 2 ++
 pkgs/development/libraries/libxml2/default.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index bc10a31bcf6d..3a2d6836fc11 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -31,6 +31,7 @@
   version,
   src,
   extraMeta ? { },
+  freezeUpdateScript ? false,
 }:
 
 let
@@ -141,6 +142,7 @@ stdenv'.mkDerivation (finalAttrs: {
     updateScript = gnome.updateScript {
       packageName = "libxml2";
       versionPolicy = "none";
+      freeze = freezeUpdateScript;
     };
     tests = {
       pkg-config = testers.hasPkgConfigModules {
diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 71b433584a35..940f007b97da 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -15,6 +15,7 @@ let
         tag = "v${packages.libxml2_13.version}";
         hash = "sha256-acemyYs1yRSTSLH7YCGxnQzrEDm8YPTK4HtisC36LsY=";
       };
+      freezeUpdateScript = true;
       extraMeta = {
         knownVulnerabilities = [
           "CVE-2025-6021"
