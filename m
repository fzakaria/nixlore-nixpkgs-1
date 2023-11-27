From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/76] python311Packages.jupyter-book: update relaxed deps
Date: Mon, 27 Nov 2023 18:27:18 +0000
Message-ID: <270457.patch.96b51496e57e@nixpkgs.nixlore.dev>
In-Reply-To: <270457@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457/commits/96b51496e57e7df35eecc6476fde10ab39367787
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking runtime dependencies for jupyter_book-0.15.1-py3-none-any.whl
  - myst-nb~=0.17.1 not satisifeid by version 1.0.0
  - sphinx<6,>=4 not satisifeid by version 7.2.6
  - sphinx-external-toc~=0.3.1 not satisifeid by version 1.0.0
  - sphinx-thebe~=0.2.0 not satisifeid by version 0.3.0
  - sphinxcontrib-bibtex<=2.5.0,>=2.2.0 not satisifeid by version 2.6.1
---
 pkgs/development/python-modules/jupyter-book/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index 631a853833d4..69d0734bfa00 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -65,7 +65,10 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "docutils"
-    "sphinx-design"
+    "myst-nb"
+    "sphinx"
+    "sphinx-thebe"
+    "sphinxcontrib-bibtex"
   ];
 
   pythonImportsCheck = [
