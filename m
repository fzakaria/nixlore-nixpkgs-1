From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.craft-archives: relax depdendency on python-debian
Date: Sat, 01 Mar 2025 19:58:46 +0000
Message-ID: <386190.patch.bde0806cd915@nixpkgs.nixlore.dev>
In-Reply-To: <386190@nixpkgs.nixlore.dev>
References: <386190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386190/commits/bde0806cd9150a5e2e20d5733e90cc769e26c4be
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-archives/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
index 27b0a00a3b0a..d99d7efe4e98 100644
--- a/pkgs/development/python-modules/craft-archives/default.nix
+++ b/pkgs/development/python-modules/craft-archives/default.nix
@@ -37,6 +37,10 @@ buildPythonPackage rec {
       --replace-fail "setuptools==67.7.2" "setuptools"
   '';
 
+  pythonRelaxDeps = [
+    "python-debian"
+  ];
+
   build-system = [ setuptools-scm ];
 
   dependencies = [
