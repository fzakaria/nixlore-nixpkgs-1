From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hypothesmith: Disable failing test
Date: Sat, 02 Nov 2024 22:32:45 +0000
Message-ID: <353234.patch.69c5da4e4311@nixpkgs.nixlore.dev>
In-Reply-To: <353234@nixpkgs.nixlore.dev>
References: <353234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353234/commits/69c5da4e43117b178b6cbfaa16ee2e31b5177bf3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test now fails with black 24.8.0+, so it is disabled until
(hopefully) upstream releases a new version that addresses this.
---
 pkgs/development/python-modules/hypothesmith/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hypothesmith/default.nix b/pkgs/development/python-modules/hypothesmith/default.nix
index c53c3c2e3670..fa40d34c8a82 100644
--- a/pkgs/development/python-modules/hypothesmith/default.nix
+++ b/pkgs/development/python-modules/hypothesmith/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
   disabledTests = [
     # super slow
     "test_source_code_from_libcst_node_type"
+    # https://github.com/Zac-HD/hypothesmith/issues/38
+    "test_black_autoformatter_from_grammar"
   ];
 
   pythonImportsCheck = [ "hypothesmith" ];
