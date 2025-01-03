From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/55] python313Packages.pillow-heif: test without pympler
Date: Fri, 03 Jan 2025 14:30:43 +0000
Message-ID: <370625.patch.ddf9bd393c7d@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/ddf9bd393c7dac89aa59d48fa99dc983e20d2f64
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They failed to catch up with Python 3.11 test failures, so I have no
faith in them.
---
 pkgs/development/python-modules/pillow-heif/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index 7c3a051c7b43..947dc7dd6b0e 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -22,7 +22,6 @@
   # tests
   opencv4,
   numpy,
-  pympler,
   pytestCheckHook,
 }:
 
@@ -72,7 +71,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     opencv4
     numpy
-    pympler
     pytestCheckHook
   ];
 
