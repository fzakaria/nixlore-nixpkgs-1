From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfplumber: disable additional tests depending on pypdfium2
Date: Sat, 25 May 2024 13:49:32 +0000
Message-ID: <314597.patch.324c1ac315e1@nixpkgs.nixlore.dev>
In-Reply-To: <314597@nixpkgs.nixlore.dev>
References: <314597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314597/commits/324c1ac315e1a45dcb247ad3de9b90f9bdc6dfa2
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
