From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qt5reactor: disable
Date: Mon, 25 Nov 2024 03:11:22 +0000
Message-ID: <358875.patch.2d102c3e039c@nixpkgs.nixlore.dev>
In-Reply-To: <358875@nixpkgs.nixlore.dev>
References: <358875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358875/commits/2d102c3e039c012bf2e91024d9a5300050459997
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses versioneer, which is incompatible with Python 3.12, and upstream
hasn't seen a commit in over a year.

(cherry picked from commit 9e5d4b3b17dada804f25c518b2df437f0ec1256e)
---
 pkgs/development/python-modules/qt5reactor/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/qt5reactor/default.nix b/pkgs/development/python-modules/qt5reactor/default.nix
index 08b2d7c2c1a9..3e654ee8b993 100644
--- a/pkgs/development/python-modules/qt5reactor/default.nix
+++ b/pkgs/development/python-modules/qt5reactor/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchPypi,
   pyqt5,
   twisted,
@@ -13,6 +14,9 @@ buildPythonPackage rec {
   version = "0.6.3";
   format = "setuptools";
 
+  # AttributeError: module 'configparser' has no attribute 'SafeConfigParser'
+  disabled = pythonAtLeast "3.12";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "c3470a8a25d9a339f9ca6243502a9b2277f181d772b7acbff551d5bc363b7572";
