From: "ilaumjd" <ilaumjd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.howdoi: remove broken mark on darwin and remove one bad test case
Date: Fri, 16 Aug 2024 15:08:37 +0000
Message-ID: <335138.patch.62a30ca4917d@nixpkgs.nixlore.dev>
In-Reply-To: <335138@nixpkgs.nixlore.dev>
References: <335138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335138/commits/62a30ca4917d80ba2686a09d2cc26943666929f9
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/howdoi/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/howdoi/default.nix b/pkgs/development/python-modules/howdoi/default.nix
index 53995d2de5d7..db109c2f70ee 100644
--- a/pkgs/development/python-modules/howdoi/default.nix
+++ b/pkgs/development/python-modules/howdoi/default.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   lib,
   appdirs,
   buildPythonPackage,
@@ -7,6 +6,7 @@
   colorama,
   cssselect,
   fetchFromGitHub,
+  fetchpatch,
   keep,
   lxml,
   pygments,
@@ -31,6 +31,16 @@ buildPythonPackage rec {
     hash = "sha256-u0k+h7Sp2t/JUnfPqRzDpEA+vNXB7CpyZ/SRvk+B9t0=";
   };
 
+  patches = [
+    # Bad test case fix: comparing hardcoded string to internet search result
+    # PR merged: https://github.com/gleitz/howdoi/pull/497
+    # Please remove on the next release
+    (fetchpatch {
+      url = "https://github.com/gleitz/howdoi/commit/7d24e9e1c87811a6e66d60f504381383cf1ac3fd.patch";
+      sha256 = "sha256-AFQMnMEijaExqiimbNaVeIRmZJ4Yj0nGUOEjfsvBLh8=";
+    })
+  ];
+
   propagatedBuildInputs = [
     appdirs
     cachelib
@@ -55,7 +65,6 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "howdoi" ];
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     changelog = "https://github.com/gleitz/howdoi/blob/v${version}/CHANGES.txt";
     description = "Instant coding answers via the command line";
     homepage = "https://github.com/gleitz/howdoi";
