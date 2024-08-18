From: "Tobias Poschwatta" <tp@fonz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] duff: 2014-07-03 -> 2024-02-16
Date: Sun, 18 Aug 2024 17:06:45 +0000
Message-ID: <335642.patch.4ca4fbccad71@nixpkgs.nixlore.dev>
In-Reply-To: <335642@nixpkgs.nixlore.dev>
References: <335642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335642/commits/4ca4fbccad71b5b6bc3a86f211a77db7c224a9f9
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates duff to the latest commit, removing links to a now
hostile domain.

(cherry picked from commit c5daea8c9783f40240013e0a52a6de55d16fc70e)
---
 pkgs/tools/filesystems/duff/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/filesystems/duff/default.nix b/pkgs/tools/filesystems/duff/default.nix
index 4c6f3caff79a..1059f89ea5d3 100644
--- a/pkgs/tools/filesystems/duff/default.nix
+++ b/pkgs/tools/filesystems/duff/default.nix
@@ -2,13 +2,11 @@
 
 stdenv.mkDerivation {
   pname = "duff";
-  # The last release (0.5.2) is more than 2 years old and lacks features like -D,
-  # limiting its usefulness. Upstream appears comatose if not dead.
-  version = "2014-07-03";
+  version = "2024-02-16";
 
   src = fetchFromGitHub {
-    sha256 = "1k2dx38pjzc5d624vw1cs5ipj9fprsm5vqv55agksc29m63lswnx";
-    rev = "f26d4837768b062a3f98fa075c791d9c8a0bb75c";
+    sha256 = "9lS4th+qeglsoA+1s45uEE2UGmlE3YtSy4/uGqWKU/k=";
+    rev = "c1baefa4f4d5cefbbbc7bfefc0c18356752c8a1b";
     repo = "duff";
     owner = "elmindreda";
   };
@@ -23,6 +21,8 @@ stdenv.mkDerivation {
     ./gettextize
     sed 's@po/Makefile.in\( .*\)po/Makefile.in@po/Makefile.in \1@' \
       -i configure.ac
+    # src/main.c is utf8, not ascii
+    sed '/^XGETTEXT_OPTIONS =/ s,$, --from-code=utf-8,' -i po/Makevars
   '';
 
   enableParallelBuilding = true;
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
       Duff is a Unix command-line utility for quickly finding duplicates in
       a given set of files.
     '';
-    homepage = "https://duff.dreda.org/";
+    homepage = "https://github.com/elmindreda/duff";
     license = licenses.zlib;
     platforms = platforms.all;
   };
