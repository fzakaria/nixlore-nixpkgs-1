From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.nifty8: add pytest-xdist to speed up the tests
Date: Sat, 01 Mar 2025 11:08:53 +0000
Message-ID: <386061.patch.0674f0eb9519@nixpkgs.nixlore.dev>
In-Reply-To: <386061@nixpkgs.nixlore.dev>
References: <386061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386061/commits/0674f0eb951978444977481e4b3465822b35af48
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nifty8/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index 02fa372a1f24..e833fc419715 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -21,6 +21,7 @@
 
   # test
   pytestCheckHook,
+  pytest-xdist,
   mpiCheckPhaseHook,
   openssh,
 }:
@@ -64,6 +65,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-xdist
     mpiCheckPhaseHook
     openssh
   ];
