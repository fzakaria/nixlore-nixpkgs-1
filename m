From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfplumber: disable additional tests depending on pypdfium2
Date: Fri, 31 May 2024 10:31:20 +0000
Message-ID: <316121.patch.910ea38af931@nixpkgs.nixlore.dev>
In-Reply-To: <316121@nixpkgs.nixlore.dev>
References: <316121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316121/commits/910ea38af931dcbe32e4fdd52ab9c4a37ec086e2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 324c1ac315e1a45dcb247ad3de9b90f9bdc6dfa2)
---
 pkgs/development/python-modules/pdfplumber/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pdfplumber/default.nix b/pkgs/development/python-modules/pdfplumber/default.nix
index 1a28900924d5..f18e1ad044bd 100644
--- a/pkgs/development/python-modules/pdfplumber/default.nix
+++ b/pkgs/development/python-modules/pdfplumber/default.nix
@@ -64,6 +64,8 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Tests requires pypdfium2
     "tests/test_display.py"
+    # Tests requires pypdfium2
+    "tests/test_issues.py"
     # Tests require Ghostscript
     "tests/test_repair.py"
   ];
