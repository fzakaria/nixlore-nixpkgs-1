From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: tweak for autoupdate
Date: Sun, 19 Jan 2025 00:51:39 +0000
Message-ID: <374209.c2600372163@nixpkgs.nixlore.dev>
In-Reply-To: <374209@nixpkgs.nixlore.dev>
References: <374209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374209#issuecomment-2600372163
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will work, I made my suggestion based on that log.

Offhand I'm not sure of the right args to pass to handle generating package-lock.json.
```diff
diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index 52248dc8e86e..f423738fe290 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -4,25 +4,23 @@
   fetchurl,
   testers,
   mongosh,
+  nix-update-script,
 }:
 
-let
-  source = lib.importJSON ./source.json;
-in
-buildNpmPackage {
+buildNpmPackage rec {
   pname = "mongosh";
-  inherit (source) version;
+  version = "2.3.7";
 
   src = fetchurl {
-    url = "https://registry.npmjs.org/mongosh/-/${source.filename}";
-    hash = source.integrity;
+    url = "https://registry.npmjs.org/mongosh/-/mongosh-${version}.tgz";
+    hash = "sha256-";
   };
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = source.deps;
+  npmDepsHash = "sha256-";
 
   makeCacheWritable = true;
   dontNpmBuild = true;
@@ -32,7 +30,7 @@ buildNpmPackage {
     tests.version = testers.testVersion {
       package = mongosh;
     };
-    updateScript = ./update.sh;
+    updateScript = nix-update-script {};
   };
 
   meta = {
diff --git a/pkgs/by-name/mo/mongosh/source.json b/pkgs/by-name/mo/mongosh/source.json
deleted file mode 100644
index eae2f3187d2b..000000000000
--- a/pkgs/by-name/mo/mongosh/source.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  "version": "2.3.7",
-  "integrity": "sha512-MahI3N2PZMjCTIquyTHq2vmX0pkfvdRqScl5os8/PzjdRannrdKVvGVs5uib3e90ybAjKH3PmHD3tpuMHvO7NA==",
-  "filename": "mongosh-2.3.7.tgz",
-  "deps": "sha256-KTmF6fOT/TS6/IkKJhr4f0JP5SKbI9LA+loUmGvZTkI="
-}

```
