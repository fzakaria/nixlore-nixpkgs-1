From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: fix build dependency
Date: Wed, 28 May 2025 23:30:21 +0000
Message-ID: <411918.patch.e054d78f5f5d@nixpkgs.nixlore.dev>
In-Reply-To: <411918@nixpkgs.nixlore.dev>
References: <411918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411918/commits/e054d78f5f5d1dfc18fda30aa6a32ac10d167765
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytensor/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 0fefe2c61c32..77edafdd0351 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
 
   # build-system
+  setuptools,
   cython,
   versioneer,
 
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
+    setuptools
     cython
     versioneer
   ];
