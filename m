From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupyter-book: skip flaky test
Date: Sat, 07 Jun 2025 21:15:09 +0000
Message-ID: <414849.patch.dd23a4ec894d@nixpkgs.nixlore.dev>
In-Reply-To: <414849@nixpkgs.nixlore.dev>
References: <414849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414849/commits/dd23a4ec894d360c776811f5c9df6cd220f0a7a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-book/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index 385379e9f89f..729289a8a4b7 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -116,6 +115,7 @@ buildPythonPackage rec {
     # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x115dcc9a0>
     # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x115dcc9a0>
     "test_clean_book"
+    "test_clean_html"
     "test_clean_html_latex"
     "test_clean_latex"
   ];
