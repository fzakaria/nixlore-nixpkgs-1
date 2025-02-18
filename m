From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdformat-mkdocs: fix build failure, upstream recommends no longer including mdformat-admon
Date: Tue, 18 Feb 2025 11:02:38 +0000
Message-ID: <383077.patch.e28c2ff2fc54@nixpkgs.nixlore.dev>
In-Reply-To: <383077@nixpkgs.nixlore.dev>
References: <383077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383077/commits/e28c2ff2fc544bcd6745cafd6479413f626d22d8
X-GitHub-Login: r-vdp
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
