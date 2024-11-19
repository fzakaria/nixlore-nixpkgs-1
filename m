From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.term-image: fix build
Date: Tue, 19 Nov 2024 09:32:21 +0000
Message-ID: <357209.patch.c074a6e5bcae@nixpkgs.nixlore.dev>
In-Reply-To: <357209@nixpkgs.nixlore.dev>
References: <357209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357209/commits/c074a6e5bcae6bc8f53e9494a457a82075bd25bf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not allow pillow v11, but works just fine with it.

(cherry picked from commit 927846eeff54dc0e489b607bc7ab5624e317f266)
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
