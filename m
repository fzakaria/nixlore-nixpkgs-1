From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.pint: fix pint-convert executable
Date: Sat, 15 Jun 2024 18:11:55 +0000
Message-ID: <320113.patch.45e59249d67b@nixpkgs.nixlore.dev>
In-Reply-To: <320113@nixpkgs.nixlore.dev>
References: <320113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320113/commits/45e59249d67b92873cadac0744403eac3c66a6ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By propagating numpy and uncertainties inputs.
---
 pkgs/development/python-modules/pint/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
index f9f4f80d5d25..178e738ed165 100644
--- a/pkgs/development/python-modules/pint/default.nix
+++ b/pkgs/development/python-modules/pint/default.nix
@@ -47,15 +47,18 @@ buildPythonPackage rec {
     flexcache
     flexparser
     typing-extensions
+    # Both uncertainties and numpy are not necessarily needed for every
+    # function of pint, but needed for the pint-convert executable which we
+    # necessarily distribute with this package as it is.
+    uncertainties
+    numpy
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-subtests
     pytest-benchmark
-    numpy
     matplotlib
-    uncertainties
   ];
 
   pytestFlagsArray = [ "--benchmark-disable" ];
