From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/45] python313Packages.pyatv: drop mediafile dependendcy
Date: Sun, 08 Dec 2024 16:08:43 +0000
Message-ID: <363268.patch.77fe93ecfd12@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/77fe93ecfd12d4b5dedd8cfe249f8e06f682eaed
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was not needed anymore since 0.16.0 and blocks Python 3.13 support.
---
 pkgs/development/python-modules/pyatv/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
index 43432a2d1428..649b751bea4a 100644
--- a/pkgs/development/python-modules/pyatv/default.nix
+++ b/pkgs/development/python-modules/pyatv/default.nix
@@ -8,7 +8,6 @@
   deepdiff,
   fetchFromGitHub,
   ifaddr,
-  mediafile,
   miniaudio,
   protobuf,
   pydantic,
@@ -19,7 +18,6 @@
   pytest-timeout,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   requests,
   setuptools,
   srptools,
@@ -34,8 +32,6 @@ buildPythonPackage rec {
   version = "0.16.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "postlund";
     repo = "pyatv";
@@ -55,7 +51,6 @@ buildPythonPackage rec {
     "chacha20poly1305-reuseable"
     "cryptography"
     "ifaddr"
-    "mediafile"
     "miniaudio"
     "protobuf"
     "requests"
@@ -71,7 +66,6 @@ buildPythonPackage rec {
     chacha20poly1305-reuseable
     cryptography
     ifaddr
-    mediafile
     miniaudio
     protobuf
     pydantic
