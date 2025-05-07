From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] typedload: use python.interpreter instead of constructing it on our own
Date: Wed, 07 May 2025 19:46:48 +0000
Message-ID: <405037.patch.58a48dd33e49@nixpkgs.nixlore.dev>
In-Reply-To: <405037@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037/commits/58a48dd33e4985be377fc979b5ce457c3561dca7
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/development/python-modules/typedload/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
index 1faa0a4d44eb..b2d0f81059bd 100644
--- a/pkgs/development/python-modules/typedload/default.nix
+++ b/pkgs/development/python-modules/typedload/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  preBuild = "python${python.pythonVersion} gensetup.py --pyproject.toml; rm -rf perftest;";
+  preBuild = "${python.interpreter} gensetup.py --pyproject.toml; rm -rf perftest;";
 
   nativeCheckInputs = [
     attrs
