From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfaketime: clean
Date: Wed, 04 Jun 2025 14:00:16 +0000
Message-ID: <413916.patch.5fdccf8d9123@nixpkgs.nixlore.dev>
In-Reply-To: <413916@nixpkgs.nixlore.dev>
References: <413916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413916/commits/5fdccf8d9123f82a437e2e62b863da37db120a38
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfaketime/package.nix | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 9c7847b94567..beee9e912350 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -2,19 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+
   perl,
   coreutils,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libfaketime";
   version = "0.9.11";
 
   src = fetchFromGitHub {
     owner = "wolfcw";
     repo = "libfaketime";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-a0TjHYzwbkRQyvr9Sj/DqjgLBnE1Z8kjsTQxTfGqLjE=";
   };
 
@@ -24,11 +24,10 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs test src
-    for a in test/functests/test_exclude_mono.sh src/faketime.c ; do
-      substituteInPlace $a \
-        --replace-fail /bin/bash ${stdenv.shell}
-    done
-    substituteInPlace src/faketime.c --replace-fail @DATE_CMD@ ${coreutils}/bin/date
+    substituteInPlace test/functests/test_exclude_mono.sh src/faketime.c \
+      --replace-fail /bin/bash ${stdenv.shell}
+    substituteInPlace src/faketime.c \
+      --replace-fail @DATE_CMD@ ${lib.getExe' coreutils "date"}
   '';
 
   PREFIX = placeholder "out";
@@ -49,12 +48,12 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Report faked system time to programs without having to change the system-wide time";
     homepage = "https://github.com/wolfcw/libfaketime/";
-    license = licenses.gpl2;
-    platforms = platforms.all;
-    maintainers = [ maintainers.bjornfor ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.bjornfor ];
     mainProgram = "faketime";
   };
-}
+})
