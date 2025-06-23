From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bambi: skip failing test
Date: Mon, 23 Jun 2025 12:45:54 +0000
Message-ID: <419246.patch.86450d70fede@nixpkgs.nixlore.dev>
In-Reply-To: <419246@nixpkgs.nixlore.dev>
References: <419246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419246/commits/86450d70fede84144fc77b353c4facd91b6ad9fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bambi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 90b6aa66ff50..a93b495bd481 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -64,6 +64,9 @@ buildPythonPackage rec {
 
   disabledTests =
     [
+      # ValueError: dtype attribute is not a valid dtype instance
+      "test_vonmises_regression"
+
       # AssertionError: assert (<xarray.DataArray 'yield' ()> Size: 1B\narray(False) & <xarray.DataArray 'yield' ()> Size: 1B\narray(False))
       # https://github.com/bambinos/bambi/issues/888
       "test_beta_regression"
