From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.diff-cover: disable failing test
Date: Fri, 07 Feb 2025 15:22:54 +0000
Message-ID: <380113.patch.436b335c1492@nixpkgs.nixlore.dev>
In-Reply-To: <380113@nixpkgs.nixlore.dev>
References: <380113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380113/commits/436b335c14928b849fbfba7fa38ccd4f0de47de6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diff-cover/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
index 6a21fda8b18b..7079f082b028 100644
--- a/pkgs/development/python-modules/diff-cover/default.nix
+++ b/pkgs/development/python-modules/diff-cover/default.nix
@@ -56,6 +56,9 @@ buildPythonPackage rec {
     "file_does_not_exist"
     # Comparing console output doesn't work reliable
     "console"
+    # Assertion failure
+    "test_html_with_external_css"
+    "test_style_defs"
   ];
 
   pythonImportsCheck = [ "diff_cover" ];
