From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zssh
Date: Sun, 12 Jan 2025 04:32:18 +0000
Message-ID: <371139.c2585582544@nixpkgs.nixlore.dev>
In-Reply-To: <371139@nixpkgs.nixlore.dev>
References: <371139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371139#issuecomment-2585582544
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


either

apply Debian patches
```diff
diff --git a/pkgs/by-name/zs/zssh/package.nix b/pkgs/by-name/zs/zssh/package.nix
index 3720976f055f..27b36343fa04 100644
--- a/pkgs/by-name/zs/zssh/package.nix
+++ b/pkgs/by-name/zs/zssh/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchurl,
   readline,
+  autoreconfHook,
 }:
 
 let
@@ -17,22 +19,65 @@ stdenv.mkDerivation rec {
     sha256 = "06z73iq59lz8ibjrgs7d3xl39vh9yld1988yx8khssch4pw41s52";
   };
 
-  buildInputs = [ readline ];
+  patches =
+    let
+      # https://salsa.debian.org/debian/zssh/-/tree/858dce8fb75c49f0216894c02dccd32832b43f13/debian/patches
+      fetchDebPatch =
+        { name, hash }:
+        fetchpatch {
+          inherit name hash;
+          url = "https://salsa.debian.org/debian/zssh/-/raw/858dce8fb75c49f0216894c02dccd32832b43f13/debian/patches/${name}";
+        };
+    in
+    map fetchDebPatch [
+      {
+        name = "0001-Remove-build-instruction-about-lrzsz.patch";
+        hash = "sha256-R32sVDxplOieakIy41RWulp44a18VxLCGMwMRwvisgE=";
+      }
+      {
+        name = "0002-Install-files-into-under-DESTDIR.patch";
+        hash = "sha256-ibIjp6Wo9jzFCviZgsWrlxKBUDEiEwbVsESvOk+n1j8=";
+      }
+      {
+        name = "0003-Do-not-symlink-zssh-to-ztelnet.patch";
+        hash = "sha256-m/QAO9HkmCZWVDm7gVrOmlU3xyxNs+xlpUyiNXGO5c4=";
+      }
+      {
+        name = "0004-Use-GNU-openpty-library-for-pty.h.patch";
+        hash = "sha256-u2ILlgd5K/Caybuxxt4H3jYiUL4p4+ziEDMeyrPT7HE=";
+      }
+      {
+        name = "0005-Do-not-call-strip-in-build-process.patch";
+        hash = "sha256-15c0qPJ36w9NsqPl5KMZoj4AoeEryqKD3fyQGVBminU=";
+      }
+      {
+        name = "0006-replace-CPPFunction-call-with-rl_completion_func_t.patch";
+        hash = "sha256-oXQEE7Ht6UglD8HsQpluPEVCbSRhJG6aMlrH3ZKFsSQ=";
+      }
+      {
+        name = "0007-Fix-typo-in-man-page-zssh.1.patch";
+        hash = "sha256-Gdq0sElUWAuwPXIJ7qz1ko0uWuH1fKdkHrZPhqJmxyo=";
+      }
+      {
+        name = "0008-Strip-build-date-from-version-string-to-enable-repro.patch";
+        hash = "sha256-rTwNxErzuhFr8GkRWxsGVWJtjsKoVDErDBskRKIWqik=";
+      }
+    ];
+
+  # Cargo-culted from Arch, returns “out of pty's” without it
+  # "https://raw.githubusercontent.com/archlinux/svntogit-community/0a7c92543f9309856d02e31196f06d7c3eaa8b67/trunk/fix_use_ptmx_on_arch.patch";
+  postPatch = ''
+    substituteInPlace configure.in \
+      --replace-fail 'test -c /dev/ptmx && test -c /dev/pts/0' 'test -c /dev/ptmx'
+  '';
 
-  patches = [
-    # Cargo-culted from Arch, returns “out of pty's” without it
-    (fetchurl {
-      name = "fix_use_ptmx_on_arch.patch";
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/0a7c92543f9309856d02e31196f06d7c3eaa8b67/trunk/fix_use_ptmx_on_arch.patch";
-      sha256 = "12daw9wpy58ql882zww945wk9cg2adwp8qsr5rvazx0xq0qawgbr";
-    })
-  ];
+  nativeBuildInputs = [ autoreconfHook ];
 
-  patchFlags = [ "-p0" ];
+  buildInputs = [ readline ];
 
   # The makefile does not create the directories
-  postBuild = ''
-    install -dm755 "$out"/{bin,man/man1}
+  preInstall = ''
+    install -dm755 "$out"/{bin,share/man/man1}
   '';
 
   meta = {

```
or

use autoreconfHook and add missing include
```diff
diff --git a/pkgs/by-name/zs/zssh/package.nix b/pkgs/by-name/zs/zssh/package.nix
index 3720976f055f..de0a128b4af4 100644
--- a/pkgs/by-name/zs/zssh/package.nix
+++ b/pkgs/by-name/zs/zssh/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
   readline,
 }:
 
@@ -17,22 +18,21 @@ stdenv.mkDerivation rec {
     sha256 = "06z73iq59lz8ibjrgs7d3xl39vh9yld1988yx8khssch4pw41s52";
   };
 
-  buildInputs = [ readline ];
-
-  patches = [
+  postPatch = ''
     # Cargo-culted from Arch, returns “out of pty's” without it
-    (fetchurl {
-      name = "fix_use_ptmx_on_arch.patch";
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/0a7c92543f9309856d02e31196f06d7c3eaa8b67/trunk/fix_use_ptmx_on_arch.patch";
-      sha256 = "12daw9wpy58ql882zww945wk9cg2adwp8qsr5rvazx0xq0qawgbr";
-    })
-  ];
+    # "https://raw.githubusercontent.com/archlinux/svntogit-community/0a7c92543f9309856d02e31196f06d7c3eaa8b67/trunk/fix_use_ptmx_on_arch.patch";
+    substituteInPlace configure.in \
+      --replace-fail 'test -c /dev/ptmx && test -c /dev/pts/0' 'test -c /dev/ptmx'
 
-  patchFlags = [ "-p0" ];
+    sed -i 1i'#include <pty.h>' openpty.c
+  '';
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ readline ];
 
   # The makefile does not create the directories
-  postBuild = ''
-    install -dm755 "$out"/{bin,man/man1}
+  preInstall = ''
+    install -dm755 "$out"/{bin,share/man/man1}
   '';
 
   meta = {

```
fix the build for me.
