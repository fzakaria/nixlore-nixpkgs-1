From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Sat, 18 Jan 2025 01:42:35 +0000
Message-ID: <371942.c2599459313@nixpkgs.nixlore.dev>
In-Reply-To: <371942@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#issuecomment-2599459313
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Applying the following on top of your pr seems to work for me. Something internal to buildNpmPackage seems to have changed...
```diff
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 6a9c5f5973c3..f3e314446a00 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -180,7 +180,7 @@ buildNpmPackage' {
   # Required because vips tries to write to the cache dir
   makeCacheWritable = true;
 
-  preConfigure = ''
+  prePatch = ''
     # we manually build sharp from source later on
     # FIXME figure out why otherwise it fails with
     #     error: 'NewOrCopy' is not a member of 'Napi::Buffer<char>'
@@ -213,9 +213,6 @@ buildNpmPackage' {
   installPhase = ''
     runHook preInstall
 
-    npm config delete cache
-    npm prune --omit=dev
-
     # remove build artifacts that bloat the closure
     rm -r node_modules/**/{*.target.mk,binding.Makefile,config.gypi,Makefile,Release/.deps}
```
