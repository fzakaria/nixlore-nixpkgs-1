From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdirsyncer: fix build by relaxing aiostream
Date: Sun, 14 Jan 2024 13:36:33 +0000
Message-ID: <280935.patch.e5fb7f2ef9f0@nixpkgs.nixlore.dev>
In-Reply-To: <280935@nixpkgs.nixlore.dev>
References: <280935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280935/commits/e5fb7f2ef9f0c826d53339b602d42a4cc1380c76
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vdirsyncer depends on aiostream<5.0, but aiostream 5 didn't introduce
any changes which break vdirsyncer as far as I know thus relaxing the
dependency fixes the build
---
 pkgs/development/python-modules/vdirsyncer/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index 70446323f1d9..b9046f991f6c 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -22,6 +22,7 @@
 , aioresponses
 , vdirsyncer
 , testers
+, pythonRelaxDepsHook
 }:
 
 buildPythonPackage rec {
@@ -44,6 +45,11 @@ buildPythonPackage rec {
     setuptools
     setuptools-scm
     wheel
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "aiostream"
   ];
 
   propagatedBuildInputs = [
