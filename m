From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] aiger: fix sed replacements
Date: Sun, 26 May 2024 19:09:43 +0000
Message-ID: <314920.patch.713905dc22c1@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/713905dc22c1135fee2b1cd54695e655da7acce1
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/aiger/default.nix           |  4 +-
 .../logic/aiger/fix-configure-sed.patch       | 48 +++++++++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/science/logic/aiger/fix-configure-sed.patch

diff --git a/pkgs/applications/science/logic/aiger/default.nix b/pkgs/applications/science/logic/aiger/default.nix
index 5b9e8f62aa01..00599a3b5131 100644
--- a/pkgs/applications/science/logic/aiger/default.nix
+++ b/pkgs/applications/science/logic/aiger/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
   patches = [
     # Fix implicit declaration of `isatty`, which is an error with newer versions of clang.
     ./fix-missing-header.patch
+    # Fixes sed replacements when $CC (or other variables) contain special characters.
+    ./fix-configure-sed.patch
   ];
 
   enableParallelBuilding = true;
@@ -22,7 +24,7 @@ stdenv.mkDerivation rec {
     ln -s ${picosat}/include/picosat/picosat.h ../picosat/picosat.h
     ln -s ${picosat}/lib/picosat.o             ../picosat/picosat.o
     ln -s ${picosat}/share/picosat.version     ../picosat/VERSION
-    ./configure.sh
+    bash configure.sh
   '';
 
   installPhase = ''
diff --git a/pkgs/applications/science/logic/aiger/fix-configure-sed.patch b/pkgs/applications/science/logic/aiger/fix-configure-sed.patch
new file mode 100644
index 000000000000..1e0e3b63adf9
--- /dev/null
+++ b/pkgs/applications/science/logic/aiger/fix-configure-sed.patch
@@ -0,0 +1,48 @@
+Fixes sed replacements when variables contain special replacement string
+characters ('\', '&' and separator '/').
+
+diff -u a/configure.sh b/configure.sh
+--- a/configure.sh
++++ b/configure.sh
+@@ -131,21 +131,27 @@
+   wrn "no proper '../lingeling' nor '../picosat' (will not build 'aigbmc' nor 'aigdep')"
+ fi
+ 
++# Use Bash to quote replacement string for sed.
++# https://gist.github.com/tie/7e81aaa4b357c486abc197bdbe00f27c
++function quoteSedReplacement() {
++  echo "${!1//[\/\\&$'\n']/\\&}"
++}
++
+ msg "compiling with: $CC $CFLAGS"
+ rm -f makefile
+ sed \
+-  -e "s/@CC@/$CC/" \
+-  -e "s/@CFLAGS@/$CFLAGS/" \
+-  -e "s/@AIGBMCTARGET@/$AIGBMCTARGET/" \
+-  -e "s/@AIGBMCTARGET@/$AIGBMCTARGET/" \
+-  -e "s,@AIGBMCHDEPS@,$AIGBMCHDEPS," \
+-  -e "s,@AIGBMCODEPS@,$AIGBMCODEPS," \
+-  -e "s,@AIGBMCLIBS@,$AIGBMCLIBS," \
+-  -e "s,@AIGBMCFLAGS@,$AIGBMCFLAGS," \
+-  -e "s/@AIGDEPTARGET@/$AIGDEPTARGET/" \
+-  -e "s/@AIGDEPTARGET@/$AIGDEPTARGET/" \
+-  -e "s,@AIGDEPHDEPS@,$AIGDEPHDEPS," \
+-  -e "s,@AIGDEPCODEPS@,$AIGDEPCODEPS," \
+-  -e "s,@AIGDEPLIBS@,$AIGDEPLIBS," \
+-  -e "s,@AIGDEPFLAGS@,$AIGDEPFLAGS," \
++  -e "s/@CC@/$(quoteSedReplacement CC)/" \
++  -e "s/@CFLAGS@/$(quoteSedReplacement CFLAGS)/" \
++  -e "s/@AIGBMCTARGET@/$(quoteSedReplacement AIGBMCTARGET)/" \
++  -e "s/@AIGBMCTARGET@/$(quoteSedReplacement AIGBMCTARGET)/" \
++  -e "s/@AIGBMCHDEPS@/$(quoteSedReplacement AIGBMCHDEPS)/" \
++  -e "s/@AIGBMCODEPS@/$(quoteSedReplacement AIGBMCODEPS)/" \
++  -e "s/@AIGBMCLIBS@/$(quoteSedReplacement AIGBMCLIBS)/" \
++  -e "s/@AIGBMCFLAGS@/$(quoteSedReplacement AIGBMCFLAGS)/" \
++  -e "s/@AIGDEPTARGET@/$(quoteSedReplacement AIGDEPTARGET)/" \
++  -e "s/@AIGDEPTARGET@/$(quoteSedReplacement AIGDEPTARGET)/" \
++  -e "s/@AIGDEPHDEPS@/$(quoteSedReplacement AIGDEPHDEPS)/" \
++  -e "s/@AIGDEPCODEPS@/$(quoteSedReplacement AIGDEPCODEPS)/" \
++  -e "s/@AIGDEPLIBS@/$(quoteSedReplacement AIGDEPLIBS)/" \
++  -e "s/@AIGDEPFLAGS@/$(quoteSedReplacement AIGDEPFLAGS)/" \
+   makefile.in > makefile
