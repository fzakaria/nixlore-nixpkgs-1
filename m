From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avr-libc: 2.2.0 -> 2.2.1
Date: Sat, 17 Aug 2024 23:05:06 +0000
Message-ID: <335480.patch.b7b0f06c6592@nixpkgs.nixlore.dev>
In-Reply-To: <335480@nixpkgs.nixlore.dev>
References: <335480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335480/commits/b7b0f06c6592b08a948724a394c1251431cbec17
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/avr/libc/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/misc/avr/libc/default.nix b/pkgs/development/misc/avr/libc/default.nix
index c2b35ed72204..0d856a44878b 100644
--- a/pkgs/development/misc/avr/libc/default.nix
+++ b/pkgs/development/misc/avr/libc/default.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchurl, automake, autoconf }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "avr-libc";
-  version = "2.2.0";
+  version = "2.2.1";
 
-  tag_version = builtins.replaceStrings ["."] ["_"] version;
+  tag_version = builtins.replaceStrings ["."] ["_"] finalAttrs.version;
   src = fetchurl {
-    url = "https://github.com/avrdudes/avr-libc/releases/download/avr-libc-${tag_version}-release/avr-libc-${version}.tar.bz2";
-    hash = "sha256-Bxjv1PVCeId9ploLIDtAIHOzDgTf6piObyqINa0HHTU=";
+    url = "https://github.com/avrdudes/avr-libc/releases/download/avr-libc-${finalAttrs.tag_version}-release/avr-libc-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-AGpjBsu8k4w721g6xU+T/n18jPl/nN6R+RxvsCc6tGU=";
   };
 
   nativeBuildInputs = [ automake autoconf ];
@@ -29,4 +29,4 @@ stdenv.mkDerivation rec {
     platforms = [ "avr-none" ];
     maintainers = with maintainers; [ mguentner emilytrau ];
   };
-}
+})
