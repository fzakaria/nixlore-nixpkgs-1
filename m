From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.torrent-parser: refactor
Date: Sat, 04 Nov 2023 04:36:50 +0000
Message-ID: <265386.patch.8e7947fa0604@nixpkgs.nixlore.dev>
In-Reply-To: <265386@nixpkgs.nixlore.dev>
References: <265386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265386/commits/8e7947fa0604dedddc4a2d38837f3b4c47310b3f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torrent-parser/default.nix | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torrent-parser/default.nix b/pkgs/development/python-modules/torrent-parser/default.nix
index 42250d0348a1..2e946229747f 100644
--- a/pkgs/development/python-modules/torrent-parser/default.nix
+++ b/pkgs/development/python-modules/torrent-parser/default.nix
@@ -1,20 +1,38 @@
-{ buildPythonPackage, lib, fetchFromGitHub }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "torrent-parser";
   version = "0.4.1";
+  pyproject = true;
 
-  # No tarballs on Pypi
   src = fetchFromGitHub {
     owner  = "7sDream";
     repo   = "torrent_parser";
     rev    = "v${version}";
-    sha256 = "sha256-zM738r3o9dGZYoWLN7fM4E06m6YPcAODEkgDS6wU/Sc=";
+    hash = "sha256-zM738r3o9dGZYoWLN7fM4E06m6YPcAODEkgDS6wU/Sc=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "torrent_parser"
+  ];
+
   meta = {
     description = "A .torrent file parser and creator for both Python 2 and 3";
     homepage    = "https://github.com/7sDream/torrent_parser";
+    changelog = "https://github.com/7sDream/torrent_parser/blob/${src.rev}/CHANGELOG.md";
     license     = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
   };
