From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Sun, 03 Nov 2024 15:45:16 +0000
Message-ID: <347825.c2453472246@nixpkgs.nixlore.dev>
In-Reply-To: <347825@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#issuecomment-2453472246
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index c2daf4ea2060..c3284a8e3381 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -9,14 +9,15 @@
   nodejs,
   yarn,
   nixosTests,
+  nix-update-script,
 }:
 let
-  version = "24.10.1";
+  version = "24.11.0";
   src = fetchFromGitHub {
     owner = "actualbudget";
     repo = "actual-server";
     rev = "v${version}";
-    hash = "sha256-VJAD+lNamwuYmiPJLXkum6piGi5zLOHBp8cUeZagb4s=";
+    hash = "sha256-tEanuY2GRufLbyjkhwFcsn8Nl3wlf/PbVJjzJfTTk7g=";
   };
 
   # We cannot use fetchYarnDeps because that doesn't support yarn2/berry
@@ -72,7 +73,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-eNpOS21pkamugoYVhzsEnstxeVN/J06yDZcshfr0Ek4=";
+    outputHash = "sha256-yda1GdnPRHOoaJzkGz755Lm9/J60lFDsVvBgf/2e+3I=";
   };
 in
 stdenv.mkDerivation {
@@ -101,6 +102,7 @@ stdenv.mkDerivation {
   passthru = {
     inherit offlineCache;
     tests = nixosTests.actual;
+    passthru.updateScript = nix-update-script { };
   };
 
   meta = {
```
