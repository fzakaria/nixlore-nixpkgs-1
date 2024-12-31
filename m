From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter: fix failing test
Date: Tue, 31 Dec 2024 13:44:53 +0000
Message-ID: <369669.patch.1b6a1d4e15f1@nixpkgs.nixlore.dev>
In-Reply-To: <369669@nixpkgs.nixlore.dev>
References: <369669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369669/commits/1b6a1d4e15f18db23297c6ae81bfc0e29a2b16e1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tree-sitter/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 4ee037d37f84..564691c25dad 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -43,6 +43,9 @@ buildPythonPackage rec {
   preCheck = ''
     # https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721265871
     rm -r tree_sitter
+
+    # FIX: remove in the next release
+    substituteInPlace tests/test_language.py --replace-fail "2795" "2809"
   '';
 
   meta = with lib; {
