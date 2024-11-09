From: "Mateusz Kubica" <mateusz@kubica.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.meep: add mpb support
Date: Sat, 09 Nov 2024 18:09:44 +0000
Message-ID: <354821.patch.312b6643afbd@nixpkgs.nixlore.dev>
In-Reply-To: <354821@nixpkgs.nixlore.dev>
References: <354821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354821/commits/312b6643afbdbd915dbad8e137755e12e1884b91
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meep/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index ab8e238dc6d0..6bd726428989 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -19,6 +19,7 @@
   libctl,
   libGDSII,
   guile,
+  mpb,
   python,
   numpy,
   scipy,
@@ -72,6 +73,7 @@ buildPythonPackage rec {
     libGDSII
     guile
     gsl
+    mpb
   ];
 
   propagatedBuildInputs =
@@ -124,6 +126,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mpiCheckPhaseHook
   ];
+  pythonImportCheck = [
+    "meep.mpb"
+  ];
   checkPhase = ''
     runHook preCheck
 
@@ -154,12 +159,12 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Free finite-difference time-domain (FDTD) software for electromagnetic simulations";
     homepage = "https://meep.readthedocs.io/en/latest/";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       sheepforce
       markuskowa
     ];
