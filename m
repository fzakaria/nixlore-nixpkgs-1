From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] bsd: shellcheck setup hook
Date: Sun, 08 Sep 2024 20:27:59 +0000
Message-ID: <340592.patch.88a44bc84321@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592/commits/88a44bc843212804c01545e621d18f52a6bdfe00
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/setup-hook.sh | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
index f711e423683b..08dfdd4b14b6 100644
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/setup-hook.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash disable=SC2154,SC2164
+
 # BSD makefiles should be able to detect this
 # but without they end up using gcc on Darwin stdenv
 addMakeFlags() {
@@ -60,13 +62,13 @@ setBSDSourceDir() {
   sourceRoot=$PWD/$sourceRoot
   export BSDSRCDIR=$sourceRoot
   export _SRC_TOP_=$BSDSRCDIR
-  cd $sourceRoot
+  cd "$sourceRoot"
 }
 
 cdBSDPath() {
   if [ -d "$COMPONENT_PATH" ]
     then sourceRoot=$sourceRoot/$COMPONENT_PATH
-    cd $COMPONENT_PATH
+    cd "$COMPONENT_PATH"
   fi
 }
 
@@ -88,19 +90,19 @@ includesPhase() {
 }
 
 moveUsrDir() {
-  if [ -d $prefix ]; then
+  if [ -d "$prefix" ]; then
     # Remove lingering /usr references
-    if [ -d $prefix/usr ]; then
+    if [ -d "$prefix/usr" ]; then
       # Didn't try using rsync yet because per
       # https://unix.stackexchange.com/questions/127712/merging-folders-with-mv,
       # it's not neessarily better.
-      pushd $prefix/usr
-      find . -type d -exec mkdir -p $out/\{} \;
-      find . \( -type f -o -type l \) -exec mv \{} $out/\{} \;
+      pushd "$prefix/usr"
+      find . -type d -exec mkdir -p "$out/{}" \;
+      find . \( -type f -o -type l \) -exec mv "{}" "$out/{}" \;
       popd
     fi
 
-    find $prefix -type d -empty -delete
+    find "$prefix" -type d -empty -delete
   fi
 }
 
