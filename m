From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qcodes: 0.46.0 -> 0.47.0
Date: Fri, 09 Aug 2024 08:26:12 +0000
Message-ID: <333393.patch.ab26155b8599@nixpkgs.nixlore.dev>
In-Reply-To: <333393@nixpkgs.nixlore.dev>
References: <333393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333393/commits/ab26155b8599c9203cb1a9d63b8e122c41eb1d27
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/Qcodes/compare/refs/tags/v0.46.0...v0.47.0

Changelog: https://github.com/QCoDeS/Qcodes/releases/tag/v0.47.0
---
 pkgs/development/python-modules/qcodes/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/qcodes/default.nix b/pkgs/development/python-modules/qcodes/default.nix
index e0bbde85f66b..8d4867923692 100644
--- a/pkgs/development/python-modules/qcodes/default.nix
+++ b/pkgs/development/python-modules/qcodes/default.nix
@@ -36,7 +36,6 @@
   websockets,
   wrapt,
   xarray,
-  importlib-metadata,
 
   # optional-dependencies
   jinja2,
@@ -64,16 +63,16 @@
 
 buildPythonPackage rec {
   pname = "qcodes";
-  version = "0.46.0";
+  version = "0.47.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "Qcodes";
     rev = "refs/tags/v${version}";
-    hash = "sha256-CeAX3sBE21v68KnCe8z28WTc7zMPA7usRRGh+dNijjo=";
+    hash = "sha256-Gp+HeYJGWyW49jisadnavjIpzu7C2uS2qWn7eC6okqg=";
   };
 
   build-system = [
@@ -108,7 +107,7 @@ buildPythonPackage rec {
     websockets
     wrapt
     xarray
-  ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
+  ];
 
   optional-dependencies = {
     docs = [
