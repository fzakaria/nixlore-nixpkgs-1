From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Tue, 04 Feb 2025 18:11:32 +0000
Message-ID: <365249.c2634716350@nixpkgs.nixlore.dev>
In-Reply-To: <365249@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#issuecomment-2634716350
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.15.2 is currently broken (results in http 500 error)
```diff
diff --git a/pkgs/by-name/pa/part-db/fix-composer-validate.diff b/pkgs/by-name/pa/part-db/fix-composer-validate.diff
index 73060f3e0591..3c4cd98e5cf5 100644
--- a/pkgs/by-name/pa/part-db/fix-composer-validate.diff
+++ b/pkgs/by-name/pa/part-db/fix-composer-validate.diff
@@ -2,23 +2,10 @@ diff --git a/composer.json b/composer.json
 index 0659f2ee..5a2dee70 100644
 --- a/composer.json
 +++ b/composer.json
-@@ -1,4 +1,6 @@
+@@ -1,5 +1,6 @@
  {
-+    "name": "part-db/part-db-server",
+     "name": "part-db/part-db-server",
 +    "description": "Part-DB is an Open source inventory management system for your electronic components",
      "type": "project",
      "license": "AGPL-3.0-or-later",
      "require": {
-diff --git a/composer.lock b/composer.lock
-index 614a35f7..e0c949eb 100644
---- a/composer.lock
-+++ b/composer.lock
-@@ -4,7 +4,7 @@
-         "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
-         "This file is @generated automatically"
-     ],
--    "content-hash": "465fa2ab7f9f8dad2b8cfbeaa640c136",
-+    "content-hash": "cec123f8cbf51820ba08c5c69ec2ded4",
-     "packages": [
-         {
-             "name": "amphp/amp",
diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
index 1d00c12f4228..5ec71626c0c5 100644
--- a/pkgs/by-name/pa/part-db/package.nix
+++ b/pkgs/by-name/pa/part-db/package.nix
@@ -14,7 +14,7 @@
 }:
 let
   pname = "part-db";
-  version = "1.14.5";
+  version = "1.15.2";
 
   srcWithVendor = php.buildComposerProject ({
     inherit pname version;
@@ -23,7 +23,7 @@ let
       owner = "Part-DB";
       repo = "Part-DB-server";
       tag = "v${version}";
-      hash = "sha256-KtNWog4aSnmgJsFckDuBrlnd9cj1f8kmSFi+nv2cZOg=";
+      hash = "sha256-KEzzl3CJQ8LvsmvsdBUSN6IepJ/Bapu6XZXhBvSs4hE=";
     };
 
     patches = [
@@ -40,7 +40,7 @@ let
       );
     };
 
-    vendorHash = "sha256-PJtm/3Vdm2zomUklVMKlDAe/vziJN4e+JNNf/u8N3B4=";
+    vendorHash = "sha256-zOyy7q3qqjJzJV5IVbvNcDmyqeLmTP9wjfbGlCi1lGU=";
 
     composerNoPlugins = false;
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-Mjss2UUHVUdJ4UAI3GkG6HB6g7LbJTqvgrIXFhZmw1Q=";
+    hash = "sha256-j0jvDJROla0MLnZ2LGnaYWX3eE8MRuwDbtIl2PRq2oA=";
   };
 
   nativeBuildInputs = [
```
