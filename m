From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pbzip2
Date: Mon, 06 Jan 2025 18:10:44 +0000
Message-ID: <371484.c2573646984@nixpkgs.nixlore.dev>
In-Reply-To: <371484@nixpkgs.nixlore.dev>
References: <371484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371484#issuecomment-2573646984
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/pb/pbzip2/package.nix b/pkgs/by-name/pb/pbzip2/package.nix
index 3348f0b85ee3..f338ead482a2 100644
--- a/pkgs/by-name/pb/pbzip2/package.nix
+++ b/pkgs/by-name/pb/pbzip2/package.nix
@@ -18,13 +18,23 @@ stdenv.mkDerivation rec {
     sha256 = "1rnvgcdixjzbrmcr1nv9b6ccrjfrhryaj7jwz28yxxv6lam3xlcg";
   };
 
-  buildInputs = [ bzip2 ];
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "#CXXFLAGS += -std=c++0x" "CXXFLAGS += -std=c++20"
 
-  preBuild = "substituteInPlace Makefile --replace g++ c++";
+    substituteInPlace BZ2StreamScanner.h \
+      --replace-fail "typedef unsigned char CharType;" "typedef char8_t CharType;"
 
-  installFlags = [ "PREFIX=$(out)" ];
+    substituteInPlace BZ2StreamScanner.cpp \
+      --replace-fail 'CharType bz2header[] = "' 'CharType bz2header[] = u8"'
+
+    substituteInPlace pbzip2.cpp \
+      --replace-fail '"PRIuMAX"' '" PRIuMAX "'
+  '';
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=reserved-user-defined-literal";
+  buildInputs = [ bzip2 ];
+
+  installFlags = [ "PREFIX=$(out)" ];
 
   meta = with lib; {
     homepage = "http://compression.ca/pbzip2/";

```
