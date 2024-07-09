From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python312Packages.jaconv: disable tests for python 3.12"
Date: Tue, 09 Jul 2024 13:48:46 +0000
Message-ID: <325847.patch.c97a3ace23de@nixpkgs.nixlore.dev>
In-Reply-To: <325847@nixpkgs.nixlore.dev>
References: <325847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325847/commits/c97a3ace23de27a80012cb95db5a55d29ae55fb0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 79a5e9bfc58334fa558e94d8010d356bb0af7113.
---
 pkgs/development/python-modules/jaconv/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaconv/default.nix b/pkgs/development/python-modules/jaconv/default.nix
index e1813ef320ab..474b168c6042 100644
--- a/pkgs/development/python-modules/jaconv/default.nix
+++ b/pkgs/development/python-modules/jaconv/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
     hash = "sha256-9ruhOLaYNESeKOwJs3IN6ct66fSq7My9DOyA7/cH3d0=";
   };
 
-  doCheck = pythonOlder "3.12";
-
   nativeCheckInputs = [
     nose
     pytestCheckHook
