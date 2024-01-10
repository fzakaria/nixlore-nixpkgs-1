From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Wed, 10 Jan 2024 10:52:17 +0000
Message-ID: <278907.c1884616401@nixpkgs.nixlore.dev>
In-Reply-To: <278907@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#issuecomment-1884616401
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is diff of how i build redbean

```
git diff
diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
index defc3efb8d13..d357ef9f9ebd 100644
--- a/pkgs/by-name/co/cosmopolitan/package.nix
+++ b/pkgs/by-name/co/cosmopolitan/package.nix
@@ -43,13 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
     "o//libc/crt/crt.o"
     "o//ape/ape.o"
     "o//ape/ape.lds"
+    "o//tool/net/redbean.com"
   ];
 
   checkTarget = "o//test";
 
   enableParallelBuilding = true;
 
-  doCheck = true;
+  doCheck = false;
   dontConfigure = true;
   dontFixup = true;
 
@@ -67,8 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{include,lib}
+    mkdir -p $out/{include,lib,bin}
     install o/cosmopolitan.h $out/include
+    install o/tool/net/redbean.com $out/bin
     install o/cosmopolitan.a o/libc/crt/crt.o o/ape/ape.{o,lds} o/ape/ape-no-modify-self.o $out/lib
     cp -RT . "$dist"
```
