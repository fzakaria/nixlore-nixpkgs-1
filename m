From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openusd: fix distutils dependency
Date: Sun, 22 Dec 2024 12:16:21 +0000
Message-ID: <367357.patch.80c5f8888492@nixpkgs.nixlore.dev>
In-Reply-To: <367357@nixpkgs.nixlore.dev>
References: <367357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367357/commits/80c5f888849298e494bb33efd4d36641612bb5cf
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #367007

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/openusd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index f44a712aaf80..c9e0213dce4e 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   cmake,
   darwin,
+  distutils,
   doxygen,
   draco,
   embree,
@@ -144,6 +145,7 @@ buildPythonPackage rec {
       jinja2
       numpy
       pyopengl
+      distutils
     ]
     ++ lib.optionals (withTools || withUsdView) [
       pyside-tools-uic
