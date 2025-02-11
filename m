From: "drainpixie" <121581793+drainpixie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proselint: 0.13.0 -> 0.14.0
Date: Tue, 11 Feb 2025 15:21:44 +0000
Message-ID: <381194.patch.62d6621eeb61@nixpkgs.nixlore.dev>
In-Reply-To: <381194@nixpkgs.nixlore.dev>
References: <381194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381194/commits/62d6621eeb61c9e116a083945687ee3f8c64c3b4
X-GitHub-Login: drainpixie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/proselint/default.nix | 26 ++++++++++++++------------
 pkgs/top-level/all-packages.nix       |  2 +-
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/text/proselint/default.nix b/pkgs/tools/text/proselint/default.nix
index a5bb06bc5b75..9a6e2c44c9f0 100644
--- a/pkgs/tools/text/proselint/default.nix
+++ b/pkgs/tools/text/proselint/default.nix
@@ -1,33 +1,35 @@
 {
   lib,
+  python3Packages,
   fetchurl,
   buildPythonApplication,
   click,
-  future,
-  six,
 }:
-
 buildPythonApplication rec {
   pname = "proselint";
-  version = "0.13.0";
+  version = "0.14.0";
 
   doCheck = false; # fails to pass because it tries to run in home directory
+  format = "pyproject";
 
   src = fetchurl {
     url = "mirror://pypi/p/proselint/${pname}-${version}.tar.gz";
-    sha256 = "7dd2b63cc2aa390877c4144fcd3c80706817e860b017f04882fbcd2ab0852a58";
+    sha256 = "YklkJyvqFHZ+XfJWHYfdMHZ5OMjLUvsjWFvDdYBoDoY=";
   };
 
-  propagatedBuildInputs = [
-    click
-    future
-    six
-  ];
+  nativeBuildInputs = [ python3Packages.poetry-core ];
+  propagatedBuildInputs = [ click ];
 
   meta = with lib; {
-    description = "Linter for prose";
+    description = "A linter for prose.";
     mainProgram = "proselint";
-    homepage = "http://proselint.com";
+
+    homepage = "https://github.com/amperser/proselint";
+    changelog = "https://github.com/amperser/proselint/blob/main/CHANGELOG.md#proselint${
+      version.replaceStrings [ "." ] [ "" ]
+    }";
+    downloadPage = "https://pypi.org/project/proselint/${version}/#files";
+
     license = licenses.bsd3;
     maintainers = [ ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bd5e4cf7f83..1e3625ace12f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10283,7 +10283,7 @@ with pkgs;
 
   proselint = callPackage ../tools/text/proselint {
     inherit (python3Packages)
-    buildPythonApplication click future six;
+    buildPythonApplication click;
   };
 
   prospector = callPackage ../development/tools/prospector { };
