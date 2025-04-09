From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mdformat-mkdocs: fix build failure, upstream recommends no longer including mdformat-admon
Date: Wed, 09 Apr 2025 16:04:59 +0000
Message-ID: <397406.patch.58a9d9106dcb@nixpkgs.nixlore.dev>
In-Reply-To: <397406@nixpkgs.nixlore.dev>
References: <397406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397406/commits/58a9d9106dcba255e1aa2d8b894cdf904990145f
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the warning in the README: https://github.com/KyleKing/mdformat-admon
---
 pkgs/development/python-modules/mdformat-mkdocs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-mkdocs/default.nix b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
index a6f980d4f05c..b48f9abb3a37 100644
--- a/pkgs/development/python-modules/mdformat-mkdocs/default.nix
+++ b/pkgs/development/python-modules/mdformat-mkdocs/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   flit-core,
   mdformat,
-  mdformat-admon,
   mdformat-gfm,
   mdit-py-plugins,
   more-itertools,
@@ -31,7 +30,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     mdformat
-    mdformat-admon
     mdformat-gfm
     mdit-py-plugins
     more-itertools
