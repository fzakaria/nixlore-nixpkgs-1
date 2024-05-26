From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motif: fix build with clang
Date: Sun, 26 May 2024 08:57:46 +0000
Message-ID: <302635.r2079549464@nixpkgs.nixlore.dev>
In-Reply-To: <302635@nixpkgs.nixlore.dev>
References: <302635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302635#pullrequestreview-2079549464
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin has wchar.h and wide character string functions so removing code in an ifdef with (broken) definitions will fix the build. one of the below  fixes will work. both tested on x64 darwin using current master.

replace-APPLE.diff
```diff
diff --git a/pkgs/development/libraries/motif/default.nix b/pkgs/development/libraries/motif/default.nix
index 31d4ba6385c1..6e05bb3c5afd 100644
--- a/pkgs/development/libraries/motif/default.nix
+++ b/pkgs/development/libraries/motif/default.nix
@@ -56,6 +56,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # darwin has wchar.h and wide char string functions so no need for the
+  # (broken) workaround
+  postPatch = ''
+    substituteInPlace lib/Xm/TextF.c --replace-fail 'defined(__APPLE__)' '0'
+  '';
+
   enableParallelBuilding = true;
 
   meta = with lib; {
```
alternatively, if a patch is prefered:
patch-out-APPLE.diff
```diff
diff --git a/pkgs/development/libraries/motif/TextF-fix-darwin.diff b/pkgs/development/libraries/motif/TextF-fix-darwin.diff
new file mode 100644
index 000000000000..a7a0a1dffe18
--- /dev/null
+++ b/pkgs/development/libraries/motif/TextF-fix-darwin.diff
@@ -0,0 +1,13 @@
+diff --git a/lib/Xm/TextF.c b/lib/Xm/TextF.c
+index f66076d..6496911 100644
+--- a/lib/Xm/TextF.c
++++ b/lib/Xm/TextF.c
+@@ -82,7 +82,7 @@ static char rcsid[] = "$TOG: TextF.c /main/65 1999/09/01 17:28:48 mgreess $"
+ #define FIX_1409
+ 
+ #if (defined(__FreeBSD__) && (__FreeBSD__ < 4)) || \
+-    (defined(__APPLE__) || defined(__NetBSD__) || defined(__OpenBSD__))
++    (defined(__NetBSD__) || defined(__OpenBSD__))
+ /*
+  * Modification by Integrated Computer Solutions, Inc.  May 2000
+  *
diff --git a/pkgs/development/libraries/motif/default.nix b/pkgs/development/libraries/motif/default.nix
index 31d4ba6385c1..9087764fb08b 100644
--- a/pkgs/development/libraries/motif/default.nix
+++ b/pkgs/development/libraries/motif/default.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./Remove-unsupported-weak-refs-on-darwin.patch
     ./Add-X.Org-to-bindings-file.patch
+    ./TextF-fix-darwin.diff
     (fetchpatch rec {
       name = "fix-format-security.patch";
       url = "https://raw.githubusercontent.com/void-linux/void-packages/b9a1110dabb01c052dadc1abae1413bd4afe3652/srcpkgs/motif/patches/02-${name}";
```
