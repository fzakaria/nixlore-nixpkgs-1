From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blockdiag: Disable failing test from dependency
Date: Fri, 20 Sep 2024 18:14:56 +0000
Message-ID: <343324.patch.8e62845107eb@nixpkgs.nixlore.dev>
In-Reply-To: <343324@nixpkgs.nixlore.dev>
References: <343324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343324/commits/8e62845107eb8a6dd6a447e4c7e2640e8bdd3784
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blockdiag/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/blockdiag/default.nix b/pkgs/development/python-modules/blockdiag/default.nix
index 7acdf490acb4..5859e00c6cd8 100644
--- a/pkgs/development/python-modules/blockdiag/default.nix
+++ b/pkgs/development/python-modules/blockdiag/default.nix
@@ -71,6 +71,10 @@ buildPythonPackage rec {
   disabledTests = [
     # Test require network access
     "test_app_cleans_up_images"
+    # DeprecationWarning in dependency: reportlab
+    "test_align_option_1"
+    # Comparison w/ magic values in test
+    "test_generate_with_separate"
   ];
 
   pythonImportsCheck = [ "blockdiag" ];
