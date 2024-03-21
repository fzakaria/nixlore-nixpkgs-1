From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.lexilang: disable on unsupported Python releases
Date: Thu, 21 Mar 2024 00:35:50 +0000
Message-ID: <297584.patch.8d36671e2f28@nixpkgs.nixlore.dev>
In-Reply-To: <297584@nixpkgs.nixlore.dev>
References: <297584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297584/commits/8d36671e2f280ef218f2d17eab2cb8ff5e30b724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lexilang/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
index 61ada49cdde4..5d5c29145a67 100644
--- a/pkgs/development/python-modules/lexilang/default.nix
+++ b/pkgs/development/python-modules/lexilang/default.nix
@@ -4,6 +4,7 @@
 , setuptools
 , pytestCheckHook
 , python
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -11,6 +12,8 @@ buildPythonPackage rec {
   version = "1.0.2";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "LibreTranslate";
     repo = "LexiLang";
