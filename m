From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hypchat: disable python >=3.12
Date: Thu, 06 Jun 2024 12:34:25 +0000
Message-ID: <317736.patch.2cf9fd0add4e@nixpkgs.nixlore.dev>
In-Reply-To: <317736@nixpkgs.nixlore.dev>
References: <317736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317736/commits/2cf9fd0add4e283c6ea534b64b1b5c3b74db460f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has syntax errors preventing test from running on Python 3.12.
---
 pkgs/development/python-modules/hypchat/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/hypchat/default.nix b/pkgs/development/python-modules/hypchat/default.nix
index 81bcf358efce..a1e3a703955d 100644
--- a/pkgs/development/python-modules/hypchat/default.nix
+++ b/pkgs/development/python-modules/hypchat/default.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  pythonAtLeast,
   fetchPypi,
   requests,
   six,
@@ -11,6 +12,8 @@ buildPythonPackage rec {
   version = "0.21";
   format = "setuptools";
 
+  disabled = pythonAtLeast "3.12";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "1sd8f3gihagaqd848dqy6xw457fa4f9bla1bfyni7fq3h76sjdzg";
