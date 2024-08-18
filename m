From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloudApps: continue to support license
Date: Sun, 18 Aug 2024 12:32:11 +0000
Message-ID: <335595.patch.36a6ab3c7afc@nixpkgs.nixlore.dev>
In-Reply-To: <335595@nixpkgs.nixlore.dev>
References: <335595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335595/commits/36a6ab3c7afccd37d8f1dd6debfdcf6c4c5221f6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchnextcloudapp/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix
index 4f80848bad12..fdebb1c8a726 100644
--- a/pkgs/build-support/fetchnextcloudapp/default.nix
+++ b/pkgs/build-support/fetchnextcloudapp/default.nix
@@ -4,18 +4,23 @@
 , sha256 ? ""
 , appName ? null
 , appVersion ? null
-, licenses
+, license ? null
+, licenses ? [ ]
 , patches ? [ ]
 , description ? null
 , homepage ? null
 , unpack ? false # whether to use fetchzip rather than fetchurl
 }:
+let
+  licenses' = lib.optional (license != null) license ++ licenses;
+  licenses'' = assert lib.assertMsg (lib.length licenses' > 0) "License(s) for ${url} must be specified"; licenses';
+in
 applyPatches ({
   inherit patches;
   src = (if unpack then fetchzip else fetchurl) {
     inherit url hash sha256;
     meta = {
-      license = map (license: lib.licenses.${license}) licenses;
+      license = map (license: lib.licenses.${license}) licenses'';
       longDescription = description;
       inherit homepage;
     } // lib.optionalAttrs (description != null) {
