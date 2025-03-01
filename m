From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.nifty8: remove nifty8.re as it is incompatible with the latest jax version
Date: Sat, 01 Mar 2025 11:08:52 +0000
Message-ID: <386061.patch.72d67cec14a9@nixpkgs.nixlore.dev>
In-Reply-To: <386061@nixpkgs.nixlore.dev>
References: <386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386061/commits/72d67cec14a967d475c7db65ce2c0a33d6322a8c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.mpcdf.mpg.de/ift/nifty/-/issues/414
---
 pkgs/development/python-modules/nifty8/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index 9e816b01b7fb..02fa372a1f24 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -38,6 +38,15 @@ buildPythonPackage rec {
     hash = "sha256-Q42ZhQ/T8JmkG75BexevbvVKQqfDmMG6+oTYR0Ze718=";
   };
 
+  # nifty8.re is the jax-backed version of nifty8 (the regular one uses numpy).
+  # It is not compatible with the latest jax update:
+  # https://gitlab.mpcdf.mpg.de/ift/nifty/-/issues/414
+  # While the issue is being fixed by upstream, we completely remove this package from the source and the tests.
+  postPatch = ''
+    rm -r src/re
+    rm -r test/test_re
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
