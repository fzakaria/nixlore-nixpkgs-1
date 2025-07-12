From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tree-sitter-markdown: 0.5.0 -> 0.3.2
Date: Sat, 12 Jul 2025 08:59:04 +0000
Message-ID: <424541.patch.80525edfdd48@nixpkgs.nixlore.dev>
In-Reply-To: <424541@nixpkgs.nixlore.dev>
References: <424541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424541/commits/80525edfdd481e19e27128924dad9e813d8e0ae3
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrade to the latest version on PyPI, as reverse dependencies also
pull from PyPI. The latest version on GitHub introduced breaking ABI
changes.
---
 .../python-modules/tree-sitter-markdown/default.nix          | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-markdown/default.nix b/pkgs/development/python-modules/tree-sitter-markdown/default.nix
index eacbdcaf2675..d3ea7de5ec93 100644
--- a/pkgs/development/python-modules/tree-sitter-markdown/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-markdown/default.nix
@@ -9,14 +9,15 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter-markdown";
-  version = "0.5.0";
+  # only update to the latest version on PyPI
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tree-sitter-grammars";
     repo = "tree-sitter-markdown";
     tag = "v${version}";
-    hash = "sha256-I9KDE1yZce8KIGPLG5tmv5r/NCWwN95R6fIyvGdx+So=";
+    hash = "sha256-OlVuHz9/5lxsGVT+1WhKx+7XtQiezMW1odiHGinzro8=";
   };
 
   build-system = [
