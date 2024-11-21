From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sigstore: 3.5.1 -> 3.5.3
Date: Thu, 21 Nov 2024 08:30:11 +0000
Message-ID: <357817.patch.e889fb97d064@nixpkgs.nixlore.dev>
In-Reply-To: <357817@nixpkgs.nixlore.dev>
References: <357817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357817/commits/e889fb97d0642803dcd24e0307e08eeabd4bd61a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigstore/sigstore-python/compare/refs/tags/v3.5.3...v3.5.3

Changelog: https://github.com/sigstore/sigstore-python/blob/3.5.3/CHANGELOG.md
---
 pkgs/development/python-modules/sigstore/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index 88ad6bb5d2f4..99b9674dbb7e 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "sigstore-python";
-  version = "3.5.1";
+  version = "3.5.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -36,9 +36,11 @@ buildPythonPackage rec {
     owner = "sigstore";
     repo = "sigstore-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AMKe+R1sTXdxFAelJmRiEyDNe+T55KaGK3HUARqz3Tw=";
+    hash = "sha256-pAzS/LU5me3qoJo6EmuSFPDO/lqRDKIl5hjFiysWTdM=";
   };
 
+  pythonRelaxDeps = [ "sigstore-rekor-types" ];
+
   build-system = [ flit-core ];
 
   dependencies = [
