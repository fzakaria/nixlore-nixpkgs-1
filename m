From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.parallel: init at 1.2.4
Date: Thu, 24 Oct 2024 06:15:13 +0000
Message-ID: <350771.c2434388388@nixpkgs.nixlore.dev>
In-Reply-To: <350771@nixpkgs.nixlore.dev>
References: <350771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350771#issuecomment-2434388388
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for the PR!

I've been reviewing it and here's a patch improving it:

```diff
❯ git diff
diff --git i/pkgs/development/php-packages/parallel/default.nix w/pkgs/development/php-packages/parallel/default.nix
index 74cdf222b95e..74296f1ec493 100644
--- i/pkgs/development/php-packages/parallel/default.nix
+++ w/pkgs/development/php-packages/parallel/default.nix
@@ -1,30 +1,22 @@
 {
+  buildPecl,
   lib,
   pkgs,
 }:
 
 let
-  versionData = {
-    version = "1.2.4";
-    hash = "sha256-s9W9aZpQsJLdzZ/d2E1iGDsMTAAjeWbOgWeKP6nNp0A=";
-  };
-
   # parallel requires ZTS support
   php = pkgs.php.override { ztsSupport = true; };
-
-  buildPecl = pkgs.callPackage ../../../build-support/php/build-pecl.nix {
-    php = php.unwrapped;
-  };
-
 in
-buildPecl {
-  inherit (versionData) version hash;
+(buildPecl.override { php = php.unwrapped; }) {
   pname = "parallel";
+  version = "1.2.4";
+  hash = "sha256-s9W9aZpQsJLdzZ/d2E1iGDsMTAAjeWbOgWeKP6nNp0A=";
 
-  meta = with lib; {
+  meta = {
     description = "Parallel concurrency API";
-    license = licenses.php301;
     homepage = "https://pecl.php.net/package/parallel";
-    maintainers = teams.php.members;
+    license = lib.licenses.php301;
+    maintainers = lib.teams.php.members;
   };
 }
```
