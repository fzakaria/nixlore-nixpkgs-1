From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] emilua: opt-in io_uring
Date: Fri, 28 Feb 2025 22:52:50 +0000
Message-ID: <385926.patch.5189fc147bed@nixpkgs.nixlore.dev>
In-Reply-To: <385926@nixpkgs.nixlore.dev>
References: <385926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385926/commits/5189fc147bed55dcea59fa53c87bea455d6f0983
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/interpreters/emilua/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 2ea4d9852b04..dfeb38ab2b85 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -23,6 +23,8 @@
   asciidoctor,
   makeWrapper,
   gitUpdater,
+  enableIoUring ? false,
+  emilua, # this package
 }:
 
 let
@@ -89,7 +91,8 @@ stdenv.mkDerivation (self: {
   dontUseCmakeConfigure = true;
 
   mesonFlags = [
-    (lib.mesonBool "enable_io_uring" false)
+    (lib.mesonBool "enable_io_uring" enableIoUring)
+    (lib.mesonBool "enable_file_io" enableIoUring)
     (lib.mesonBool "enable_tests" true)
     (lib.mesonBool "enable_manpages" true)
     (lib.mesonOption "version_suffix" "-nixpkgs1")
@@ -99,7 +102,8 @@ stdenv.mkDerivation (self: {
     patchShebangs src/emilua_gperf.awk --interpreter '${lib.getExe gawk} -f'
   '';
 
-  doCheck = true;
+  # io_uring is not allowed in Nix sandbox, that breaks the tests
+  doCheck = !enableIoUring;
 
   mesonCheckFlags = [
     # Skipped test: libpsx
@@ -119,6 +123,7 @@ stdenv.mkDerivation (self: {
     updateScript = gitUpdater { rev-prefix = "v"; };
     inherit boost;
     sitePackages = "lib/emilua-${(lib.concatStringsSep "." (lib.take 2 (lib.splitVersion self.version)))}";
+    tests.with-io-uring = emilua.override { enableIoUring = true; };
   };
 
   meta = {
