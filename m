From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyannotate: disable lib2to3 test
Date: Sun, 19 Jan 2025 13:07:24 +0000
Message-ID: <375047.patch.0b54f486c1d5@nixpkgs.nixlore.dev>
In-Reply-To: <375047@nixpkgs.nixlore.dev>
References: <375047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375047/commits/0b54f486c1d59b8babfdf5b191552069760f8423
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyannotate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyannotate/default.nix b/pkgs/development/python-modules/pyannotate/default.nix
index d77b60248132..efb769051def 100644
--- a/pkgs/development/python-modules/pyannotate/default.nix
+++ b/pkgs/development/python-modules/pyannotate/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
     ++ lib.optionals (pythonAtLeast "3.11") [
       # Tests are using lib2to3
       "pyannotate_tools/fixes/tests/test_annotate*.py"
+      "pyannotate_tools/annotations/tests/dundermain_test.py"
     ];
 
   meta = with lib; {
