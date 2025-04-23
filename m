From: "Maxwell L-T" <maxwell.lt@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woob: fix build by adding rich to pythonRelaxDeps
Date: Wed, 23 Apr 2025 22:04:21 +0000
Message-ID: <401249.patch.78e740786e1c@nixpkgs.nixlore.dev>
In-Reply-To: <401249@nixpkgs.nixlore.dev>
References: <401249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401249/commits/78e740786e1c2636de166e54ad313f003ae2ba40
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 6c22a1c2f187b1d6fdfcdb9104aa9b8a3c8e312b, `rich` was updated to
14.0.0. This broke the woob build, which requires 13.x.
The changes in `rich` 14.0.0 are minimal
(https://github.com/Textualize/rich/releases/tag/v14.0.0),
so this is unlikely to cause issues for woob.
---
 pkgs/development/python-modules/woob/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/woob/default.nix b/pkgs/development/python-modules/woob/default.nix
index 41450c7e27a8..cf03a672a078 100644
--- a/pkgs/development/python-modules/woob/default.nix
+++ b/pkgs/development/python-modules/woob/default.nix
@@ -49,7 +49,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  pythonRelaxDeps = [ "packaging" ];
+  pythonRelaxDeps = [
+    "packaging"
+    "rich"
+  ];
 
   propagatedBuildInputs = [
     babel
