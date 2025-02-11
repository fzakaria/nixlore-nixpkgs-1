From: "drainpixie" <121581793+drainpixie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fix: omitted lib from replaceStrings
Date: Tue, 11 Feb 2025 15:21:45 +0000
Message-ID: <381194.patch.4bfd977495ca@nixpkgs.nixlore.dev>
In-Reply-To: <381194@nixpkgs.nixlore.dev>
References: <381194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381194/commits/4bfd977495ca69855a01cbaee7fb14622708c0e2
X-GitHub-Login: drainpixie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/proselint/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/proselint/default.nix b/pkgs/tools/text/proselint/default.nix
index 9a6e2c44c9f0..b8382c9ff988 100644
--- a/pkgs/tools/text/proselint/default.nix
+++ b/pkgs/tools/text/proselint/default.nix
@@ -17,8 +17,8 @@ buildPythonApplication rec {
     sha256 = "YklkJyvqFHZ+XfJWHYfdMHZ5OMjLUvsjWFvDdYBoDoY=";
   };
 
-  nativeBuildInputs = [ python3Packages.poetry-core ];
-  propagatedBuildInputs = [ click ];
+  nativeBuildInputs = [python3Packages.poetry-core];
+  propagatedBuildInputs = [click];
 
   meta = with lib; {
     description = "A linter for prose.";
@@ -26,11 +26,12 @@ buildPythonApplication rec {
 
     homepage = "https://github.com/amperser/proselint";
     changelog = "https://github.com/amperser/proselint/blob/main/CHANGELOG.md#proselint${
-      version.replaceStrings [ "." ] [ "" ]
+      lib.replaceStrings ["."] [""] version
     }";
+
     downloadPage = "https://pypi.org/project/proselint/${version}/#files";
 
     license = licenses.bsd3;
-    maintainers = [ ];
+    maintainers = [];
   };
 }
