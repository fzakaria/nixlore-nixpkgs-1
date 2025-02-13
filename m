From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python312Packages.fastjet: mark as broken
Date: Thu, 13 Feb 2025 22:06:09 +0000
Message-ID: <381874.patch.1876a43bbfd5@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/1876a43bbfd58fdcb26e786031fec9b573389095
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastjet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastjet/default.nix b/pkgs/development/python-modules/fastjet/default.nix
index d3e62027ae77..6b57b4a8f031 100644
--- a/pkgs/development/python-modules/fastjet/default.nix
+++ b/pkgs/development/python-modules/fastjet/default.nix
@@ -1,8 +1,6 @@
 {
   lib,
-  stdenv,
   fetchPypi,
-  fetchurl,
   buildPythonPackage,
   pytestCheckHook,
   pkgs,
@@ -88,5 +86,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/scikit-hep/fastjet/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
+    # ImportError: fastjetcontribfragile.so.0: cannot open shared object file: No such file or directory
+    broken = true;
   };
 }
