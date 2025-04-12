From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] memray: skip failing tests
Date: Sat, 12 Apr 2025 09:15:16 +0000
Message-ID: <398096.patch.28870c9c629c@nixpkgs.nixlore.dev>
In-Reply-To: <398096@nixpkgs.nixlore.dev>
References: <398096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398096/commits/28870c9c629c92c99f6f083536e6bfad00ca498c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/398126
---
 pkgs/by-name/me/memray/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
index 9c8a4a3f4c5c..cec89938e5e4 100644
--- a/pkgs/by-name/me/memray/package.nix
+++ b/pkgs/by-name/me/memray/package.nix
@@ -63,6 +63,11 @@ python3Packages.buildPythonApplication rec {
   disabledTestPaths = [
     # Very time-consuming and some tests fails (performance-related?)
     "tests/integration/test_main.py"
+
+    # AssertionError since textual was updated to 3.1.0
+    # https://github.com/bloomberg/memray/issues/750
+    "tests/unit/test_tree_reporter.py"
+    "tests/unit/test_tui_reporter.py"
   ];
 
   meta = with lib; {
