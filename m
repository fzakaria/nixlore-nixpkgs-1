From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.mitmproxy: 11.0.2 -> 11.1.3
Date: Mon, 13 Jan 2025 12:04:14 +0000
Message-ID: <373425.patch.e7ae5710400b@nixpkgs.nixlore.dev>
In-Reply-To: <373425@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425/commits/e7ae5710400b229a6dbd25abfc971cbc9a6bb67c
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: misilelab <misileminecord@gmail.com>
---
 .../python-modules/mitmproxy/default.nix      | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 2e7c2bf7848b..0b24d3e1a41b 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -1,13 +1,11 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonOlder,
   # Mitmproxy requirements
   aioquic,
+  argon2-cffi,
   asgiref,
-  blinker,
   brotli,
   certifi,
   cryptography,
@@ -17,11 +15,9 @@
   hyperframe,
   kaitaistruct,
   ldap3,
-  mitmproxy-macos,
   mitmproxy-rs,
   msgpack,
   passlib,
-  protobuf5,
   publicsuffix2,
   pyopenssl,
   pyparsing,
@@ -35,7 +31,6 @@
   zstandard,
   # Additional check requirements
   hypothesis,
-  parver,
   pytest-asyncio,
   pytest-timeout,
   pytest-xdist,
@@ -45,16 +40,14 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "11.0.2";
+  version = "11.1.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-qcsPOISQjHVHh4TrQ/UihZaxB/jWBfq7AVI4U1gQPVs=";
+    hash = "sha256-gTeXxNQWVMQYiGdIyy7SS6JcuYG16KLnjxBBdjhi+lE=";
   };
 
   pythonRelaxDeps = [
@@ -65,10 +58,12 @@ buildPythonPackage rec {
     "urwid"
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aioquic
+    argon2-cffi
     asgiref
-    blinker
     brotli
     certifi
     cryptography
@@ -81,23 +76,20 @@ buildPythonPackage rec {
     mitmproxy-rs
     msgpack
     passlib
-    protobuf5
     publicsuffix2
     pyopenssl
     pyparsing
     pyperclip
     ruamel-yaml
-    setuptools
     sortedcontainers
     tornado
     urwid
     wsproto
     zstandard
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ mitmproxy-macos ];
+  ];
 
   nativeCheckInputs = [
     hypothesis
-    parver
     pytest-asyncio
     pytest-timeout
     pytest-xdist
