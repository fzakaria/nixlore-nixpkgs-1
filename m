From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphqurl: add updateScript and testVersion
Date: Sat, 24 Aug 2024 05:43:12 +0000
Message-ID: <336950.patch.ed11dd9dbbfd@nixpkgs.nixlore.dev>
In-Reply-To: <336950@nixpkgs.nixlore.dev>
References: <336950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336950/commits/ed11dd9dbbfdb60db10b2680f3b11a74ce5ac3e0
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphqurl/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gr/graphqurl/package.nix b/pkgs/by-name/gr/graphqurl/package.nix
index 779f8b3c3f8a..706d6d011371 100644
--- a/pkgs/by-name/gr/graphqurl/package.nix
+++ b/pkgs/by-name/gr/graphqurl/package.nix
@@ -2,6 +2,9 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
+  testers,
+  graphqurl,
 }:
 
 buildNpmPackage rec {
@@ -19,6 +22,15 @@ buildNpmPackage rec {
 
   dontNpmBuild = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      graphqurl-version = testers.testVersion {
+        package = graphqurl;
+      };
+    };
+  };
+
   meta = {
     description = "CLI and JS library for making GraphQL queries";
     homepage = "https://github.com/hasura/graphqurl";
