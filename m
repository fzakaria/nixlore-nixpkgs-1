From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ch341eeprom: init at 0-unstable-2021-01-05
Date: Sat, 23 Mar 2024 09:21:30 +0000
Message-ID: <295963.r1956349483@nixpkgs.nixlore.dev>
In-Reply-To: <295963@nixpkgs.nixlore.dev>
References: <295963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295963#pullrequestreview-1956349483
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. verified maintainer info matches.
why are you disabling optimizations?
you can use `makeFlags` rather than patching the Makefile.

suggested changes
```diff
diff --git a/pkgs/by-name/ch/ch341eeprom/package.nix b/pkgs/by-name/ch/ch341eeprom/package.nix
index e5e1328aa32a..dd73169b9dac 100644
--- a/pkgs/by-name/ch/ch341eeprom/package.nix
+++ b/pkgs/by-name/ch/ch341eeprom/package.nix
@@ -17,13 +17,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ libusb1 ];
 
-  dontConfigure = true;
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "CC = clang" "CC = ${stdenv.cc.targetPrefix}cc" \
-      --replace-fail "CFLAGS = -Wall -O2" "CFLAGS ?="
-  '';
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    # why is optimization disabled?
+    "CFLAGS="
+  ];
 
   installPhase = ''
     runHook preInstall

```
