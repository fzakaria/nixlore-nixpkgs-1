From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetebase: init at 0.5.6
Date: Sat, 17 Feb 2024 01:29:06 +0000
Message-ID: <261255.r1886297522@nixpkgs.nixlore.dev>
In-Reply-To: <261255@nixpkgs.nixlore.dev>
References: <261255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261255#pullrequestreview-1886297522
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 261255` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- libetebase

Please set `meta.platforms`, and consider applying the following:
```diff
diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
index 3ff845fb2da2..411e2288e125 100644
--- a/pkgs/by-name/li/libetebase/package.nix
+++ b/pkgs/by-name/li/libetebase/package.nix
@@ -4,7 +4,10 @@
 , openssl
 , lib
 , stdenv
+, testers
+, libetebase
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "libetebase";
   version = "0.5.6";
@@ -30,11 +33,16 @@ rustPlatform.buildRustPackage rec {
     ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0
   '';

+  passthru.tests.pkg-config = testers.testMetaPkgConfig libetebase;
+
   meta = with lib; {
     description = "A C library for Etebase";
     homepage = "https://www.etebase.com/";
     license = licenses.bsd3;
     broken = stdenv.isDarwin;
     maintainers = with maintainers; [ laalsaas ];
+    pkgConfigModules = [
+      "etebase"
+    ];
   };
 }
```
