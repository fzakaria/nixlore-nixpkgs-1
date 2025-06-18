From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lesscpy: buildPythonApplication -> buildPythonPackage
Date: Wed, 18 Jun 2025 14:25:28 +0000
Message-ID: <417866.patch.dcbfa640d746@nixpkgs.nixlore.dev>
In-Reply-To: <417866@nixpkgs.nixlore.dev>
References: <417866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417866/commits/dcbfa640d7468b0edc44f4c4c582562f0b3e663c
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are about to add another Python package (jupyter-themes) which
depends on lesscpy, not the lesscpy application, but the lesscpy
Python package. In order to make that package available in the
dependent's Pythons environment, we need to use buildPythonPackage
instead of buildPythonApplication.

See https://github.com/NixOS/nixpkgs/issues/45503 and
https://github.com/NixOS/nixpkgs/commit/b7e0c40d299c for more details.
---
 pkgs/by-name/le/lesscpy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lesscpy/package.nix b/pkgs/by-name/le/lesscpy/package.nix
index d2df8f483c69..8c0b148dccce 100644
--- a/pkgs/by-name/le/lesscpy/package.nix
+++ b/pkgs/by-name/le/lesscpy/package.nix
@@ -4,7 +4,7 @@
   fetchPypi,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonPackage rec {
   pname = "lesscpy";
   version = "0.15.1";
   format = "pyproject";
