From: "Jonas Fierlings" <fnoegip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blockdiag: fix missing runtime dependency
Date: Thu, 02 Jan 2025 12:02:07 +0000
Message-ID: <370209.patch.5d249c1908c0@nixpkgs.nixlore.dev>
In-Reply-To: <370209@nixpkgs.nixlore.dev>
References: <370209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370209/commits/5d249c1908c01c5f6580525df0af4cd10c675d93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `blockdiag.imagedraw` module has a runtime dependency on
[`pkg_resources`], which is part of the `setuptools` package.

[`pkg_resources`]: https://github.com/blockdiag/blockdiag/blob/3.0.0/src/blockdiag/imagedraw/__init__.py#L16

(cherry picked from commit 8c30dd41a7f580b2eac5fecfc872daed3c233dd3)
---
 pkgs/development/python-modules/blockdiag/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/blockdiag/default.nix b/pkgs/development/python-modules/blockdiag/default.nix
index 5859e00c6cd8..149d30c1dda6 100644
--- a/pkgs/development/python-modules/blockdiag/default.nix
+++ b/pkgs/development/python-modules/blockdiag/default.nix
@@ -58,6 +58,7 @@ buildPythonPackage rec {
     funcparserlib
     pillow
     reportlab
+    setuptools
     webcolors
   ];
 
