From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] m4rie: 20200125 -> 20250103
Date: Sun, 12 Jan 2025 07:17:41 +0000
Message-ID: <370480.c2585619244@nixpkgs.nixlore.dev>
In-Reply-To: <370480@nixpkgs.nixlore.dev>
References: <370480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370480#issuecomment-2585619244
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can manually remove `@SIMD_FLAGS@` from the relevant places (`Makefile.am`, `m4ri.pc.in`, `m4ri/m4ri_config.h.in`) in m4ri. Is that too conservative?

perhaps only leave in supported flags? 
```diff
diff --git a/pkgs/by-name/m4/m4ri/package.nix b/pkgs/by-name/m4/m4ri/package.nix
index c5cc261704a4..c58e74f28c71 100644
--- a/pkgs/by-name/m4/m4ri/package.nix
+++ b/pkgs/by-name/m4/m4ri/package.nix
@@ -5,6 +5,22 @@
   autoreconfHook,
 }:
 
+let
+  match = lib.concatStringsSep "\\|" (
+    [ "mmx" "sse" ]
+      ++ lib.optional stdenv.hostPlatform.aesSupport "aes"
+      ++ lib.optional stdenv.hostPlatform.avx2Support "avx2"
+      ++ lib.optional stdenv.hostPlatform.avx512Support "avx512[a-z0-9]*"
+      ++ lib.optional stdenv.hostPlatform.avxSupport "avx"
+      ++ lib.optional stdenv.hostPlatform.fma4Support "fma4"
+      ++ lib.optional stdenv.hostPlatform.fmaSupport "fma"
+      ++ lib.optional stdenv.hostPlatform.sse3Support "sse3"
+      ++ lib.optional stdenv.hostPlatform.sse4_1Support "sse4.1"
+      ++ lib.optional stdenv.hostPlatform.sse4_2Support "sse4.2"
+      ++ lib.optional stdenv.hostPlatform.sse4_aSupport "sse4a"
+      ++ lib.optional stdenv.hostPlatform.ssse3Support "ssse3"
+   );
+in
 stdenv.mkDerivation rec {
   version = "20240729";
   pname = "m4ri";
@@ -19,6 +35,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-untwo0go8O8zNO0EyZ4n/n7mngSXLr3Z/FSkXA8ptnU=";
   };
 
+  postConfigure = ''
+    oldSimd=$(awk -F= '/^SIMD_FLAGS/ { print $2 }' Makefile)
+    newSimd=($(
+      echo "$oldSimd" |
+      xargs -n1 |
+      sed -n '/^-m\(${match}\)$/p'
+    ))
+    echo "replacing $oldSimd: ''${newSimd[@]}"
+    sed -i "s/''${oldSimd}/ ''${newSimd[*]}/" $(find . -name Makefile) m4ri.pc
+  '';
+
   doCheck = true;
 
   nativeBuildInputs = [

```
