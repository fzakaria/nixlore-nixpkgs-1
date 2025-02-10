From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] linux-manual: provide simple installation check
Date: Mon, 10 Feb 2025 19:29:35 +0000
Message-ID: <380978.patch.884b4116d26a@nixpkgs.nixlore.dev>
In-Reply-To: <380978@nixpkgs.nixlore.dev>
References: <380978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380978/commits/884b4116d26aadd24ff0616bdee847eb21d69b23
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-manual/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index 9e7fcb37f90e..62111043d782 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
-  perl,
   linuxPackages_latest,
+  perl,
+  man,
 }:
 
 stdenv.mkDerivation {
@@ -10,9 +11,11 @@ stdenv.mkDerivation {
   inherit (linuxPackages_latest.kernel) version src;
 
   nativeBuildInputs = [ perl ];
+  nativeInstallCheckInputs = [ man ];
 
   dontConfigure = true;
   dontBuild = true;
+  doInstallCheck = true;
 
   postPatch = ''
     patchShebangs --build \
@@ -35,11 +38,18 @@ stdenv.mkDerivation {
         "$SHELL" -c '{ scripts/kernel-doc -man "$@" || :; } \
           | scripts/split-man.pl "$mandir"' kernel-doc
 
-    test -f "$mandir/kmalloc.9"
-
     runHook postInstall
   '';
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Check for well‐known man page
+    man -M "$out/share/man" -P cat 9 kmalloc >/dev/null
+
+    runHook postInstallCheck
+  '';
+
   meta = {
     homepage = "https://kernel.org/";
     description = "Linux kernel API manual pages";
