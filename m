From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mobi: depend on standard-imghdr
Date: Sun, 11 May 2025 00:34:06 +0000
Message-ID: <406017.patch.26e00259851c@nixpkgs.nixlore.dev>
In-Reply-To: <406017@nixpkgs.nixlore.dev>
References: <406017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406017/commits/26e00259851c05729172ba2322b46211a291443c
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mobi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mobi/default.nix b/pkgs/development/python-modules/mobi/default.nix
index 16a17e91fa9c..826b259b119a 100644
--- a/pkgs/development/python-modules/mobi/default.nix
+++ b/pkgs/development/python-modules/mobi/default.nix
@@ -6,6 +6,7 @@
   poetry-core,
   pythonOlder,
   setuptools,
+  standard-imghdr,
 }:
 
 buildPythonPackage rec {
@@ -24,6 +25,8 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "loguru" ];
 
+  dependencies = [ standard-imghdr ];
+
   nativeBuildInputs = [
     poetry-core
     setuptools
