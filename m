From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.term-image: fix build
Date: Sun, 17 Nov 2024 10:16:50 +0000
Message-ID: <356680.patch.927846eeff54@nixpkgs.nixlore.dev>
In-Reply-To: <356680@nixpkgs.nixlore.dev>
References: <356680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356680/commits/927846eeff54dc0e489b607bc7ab5624e317f266
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not allow pillow v11, but works just fine with it.
---
 pkgs/development/python-modules/term-image/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
index a0a194b47a3c..be9ebe87996d 100644
--- a/pkgs/development/python-modules/term-image/default.nix
+++ b/pkgs/development/python-modules/term-image/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   pillow,
   requests,
@@ -35,6 +34,8 @@ buildPythonPackage rec {
     urwid = [ urwid ];
   };
 
+  pythonRelaxDeps = [ "pillow" ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ] ++ optional-dependencies.urwid;
