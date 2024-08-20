From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] cbeams: modernize, add sigmanificient to maintainers
Date: Tue, 20 Aug 2024 20:17:56 +0000
Message-ID: <336152.patch.7a58572d131d@nixpkgs.nixlore.dev>
In-Reply-To: <336152@nixpkgs.nixlore.dev>
References: <336152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336152/commits/7a58572d131d0d8f36f37af05d1d51ee4aaed464
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbeams/package.nix | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cb/cbeams/package.nix b/pkgs/by-name/cb/cbeams/package.nix
index fe2463dbc36c..c5278cdbf897 100644
--- a/pkgs/by-name/cb/cbeams/package.nix
+++ b/pkgs/by-name/cb/cbeams/package.nix
@@ -1,26 +1,44 @@
-{ lib, python3Packages, fetchPypi }:
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "cbeams";
   version = "1.0.3";
+  pyproject = true;
+
   disabled = !python3Packages.isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1agcjg6kmcyvk834xd2j60mi349qi9iw3dc2vwpd7pqwq1daq3gi";
+    hash = "sha256-8Q2sWsAc39Mu34K1wWOKOJERKzBStE4GmtuzOs2T7Kk=";
   };
 
+  build-system = [ python3Packages.setuptools ];
+
   postPatch = ''
     substituteInPlace cbeams/terminal.py \
       --replace-fail "blessings" "blessed"
   '';
 
-  propagatedBuildInputs = with python3Packages; [ blessed docopt ];
+  pythonRemoveDeps = [ "blessings" ];
+
+  dependencies = with python3Packages; [
+    blessed
+    docopt
+  ];
+
+  doCheck = false; # no tests
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/tartley/cbeams";
     description = "Command-line program to draw animated colored circles in the terminal";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ oxzi ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      oxzi
+      sigmanificient
+    ];
   };
 }
