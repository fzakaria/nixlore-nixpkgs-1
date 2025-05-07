From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] typedload: make sure we use the correct Python interpreter
Date: Wed, 07 May 2025 19:46:46 +0000
Message-ID: <405037.patch.63b44a33a422@nixpkgs.nixlore.dev>
In-Reply-To: <405037@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037/commits/63b44a33a4224b4577a3e9aa29501ed0ef508dd9
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...to generate the pyproject.toml file in the preBuild step.
---
 pkgs/development/python-modules/typedload/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
index 59946718f5c1..a66a8500c214 100644
--- a/pkgs/development/python-modules/typedload/default.nix
+++ b/pkgs/development/python-modules/typedload/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  preBuild = "python3 gensetup.py --pyproject.toml; rm -rf perftest;";
+  preBuild = "python${python.pythonVersion} gensetup.py --pyproject.toml; rm -rf perftest;";
 
   nativeCheckInputs = [
     attrs
