From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] redict: 7.3.0 -> 7.3.2
Date: Thu, 23 Jan 2025 11:41:27 +0000
Message-ID: <376083.patch.0aa26717ec67@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/0aa26717ec67d906aefd2eb746cafe81ca2c7364
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b4969bde35909466c8011d31ae2a507c7e9c6d6f)
---
 pkgs/by-name/re/redict/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/redict/package.nix b/pkgs/by-name/re/redict/package.nix
index 81b11efd31b8..5cc3d0f42615 100644
--- a/pkgs/by-name/re/redict/package.nix
+++ b/pkgs/by-name/re/redict/package.nix
@@ -25,14 +25,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redict";
-  version = "7.3.0";
+  version = "7.3.2";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "redict";
     repo = "redict";
     rev = finalAttrs.version;
-    hash = "sha256-vtDb+VqDAtrce6dpDRnPO6N9Z6dFfy8fUUqNeiZ+r5c=";
+    hash = "sha256-MY4OWoYQ4a5efqcUTN6lNL/kd1VrJ/OBqKw27cQ5WC8=";
   };
 
   patches = lib.optionals useSystemJemalloc [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals tlsSupport [ openssl ];
 
   preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/Makefile --replace "-flto" ""
+    substituteInPlace src/Makefile --replace-fail "-flto" ""
   '';
 
   # More cross-compiling fixes.
@@ -73,21 +73,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   # darwin currently lacks a pure `pgrep` which is extensively used here
   doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
     which
     tcl
     ps
   ] ++ lib.optionals stdenv.hostPlatform.isStatic [ getconf ];
+
   checkPhase = ''
     runHook preCheck
 
     # disable test "Connect multiple replicas at the same time": even
     # upstream find this test too timing-sensitive
     substituteInPlace tests/integration/replication.tcl \
-      --replace 'foreach mdl {no yes}' 'foreach mdl {}'
+      --replace-fail "foreach mdl {no yes}" "foreach mdl {}"
 
     substituteInPlace tests/support/server.tcl \
-      --replace 'exec /usr/bin/env' 'exec env'
+      --replace-fail "exec /usr/bin/env" "exec env"
 
     sed -i '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
       tests/support/util.tcl
@@ -104,13 +106,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.redict = nixosTests.redict;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://redict.io";
     description = "Distributed key/value store";
-    license = licenses.lgpl3Only;
-    platforms = platforms.all;
+    license = lib.licenses.lgpl3Only;
+    platforms = lib.platforms.all;
     changelog = "https://codeberg.org/redict/redict/releases/tag/${finalAttrs.version}";
-    maintainers = with maintainers; [ yuka ];
+    maintainers = with lib.maintainers; [ yuka ];
     mainProgram = "redict-cli";
   };
 })
