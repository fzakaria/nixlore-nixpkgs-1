From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.redshift-connector: remove 'test' from pytest args; fix build
Date: Tue, 21 Nov 2023 02:45:34 +0000
Message-ID: <268850.patch.fa436286e670@nixpkgs.nixlore.dev>
In-Reply-To: <268850@nixpkgs.nixlore.dev>
References: <268850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268850/commits/fa436286e6704a99e37e17eef3987fb77c330f8f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change just no-ops the args added to pytest in setup.cfg to fix the
unit tests.

The python3.11 change
https://github.com/NixOS/nixpkgs/commit/b5eaf5b39eb8610fe44b1a4f116c9a0cc2e27f89
updated 2.0.911 -> 2.0.914 which pulled in this commit that modified
setup.cfg
https://github.com/aws/amazon-redshift-python-driver/commit/2e782578f27f2ce2635011770b008186012b274a
and broke the unit tests
---
 .../development/python-modules/redshift-connector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
index 7bf21823e7bb..4bd4b3c14619 100644
--- a/pkgs/development/python-modules/redshift-connector/default.nix
+++ b/pkgs/development/python-modules/redshift-connector/default.nix
@@ -27,9 +27,9 @@ buildPythonPackage rec {
     hash = "sha256-fGOo9FgVMI6ayyB3EMN6RGThwWciShcBZzWTZWtOt8E=";
   };
 
-  # disable test coverage
+  # remove addops as they add test directory and coverage parameters to pytest
   postPatch = ''
-    sed -i "/--cov/d" setup.cfg
+    substituteInPlace setup.cfg --replace 'addopts =' 'no-opts ='
   '';
 
   propagatedBuildInputs = [
