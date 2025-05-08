From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cut-cross-entropy: remove restriction on Python 3.13
Date: Thu, 08 May 2025 16:15:47 +0000
Message-ID: <405291.patch.66587197d6a7@nixpkgs.nixlore.dev>
In-Reply-To: <405291@nixpkgs.nixlore.dev>
References: <405291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405291/commits/66587197d6a798c33f4e8998d34d7dacbd368f06
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.13 support requires PyTorch 2.6, which
has been merged into master after this package
has been merged, in https://github.com/NixOS/nixpkgs/pull/377785.

This restriction is no longer required.
---
 .../development/python-modules/cut-cross-entropy/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index df404e9c508a..5b20239c56e1 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -18,7 +18,6 @@
   huggingface-hub,
   pandas,
   pytestCheckHook,
-  pythonAtLeast,
   tqdm,
   transformers,
 }:
@@ -37,10 +36,6 @@ buildPythonPackage {
     hash = "sha256-BVPon+T7chkpozX/IZU3KZMw1zRzlYVvF/22JWKjT2Y=";
   };
 
-  # Python 3.13 support requires PyTorch 2.6, which is not merged into master yet
-  # https://github.com/NixOS/nixpkgs/pull/377785
-  disabled = pythonAtLeast "3.13";
-
   build-system = [
     setuptools
     setuptools-scm
