From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipy: Disable tests on i686
Date: Thu, 28 Dec 2023 11:08:03 +0000
Message-ID: <277306.patch.97b257a150f6@nixpkgs.nixlore.dev>
In-Reply-To: <277306@nixpkgs.nixlore.dev>
References: <277306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277306/commits/97b257a150f6f7a2b381a0d4b6cc27d2820a12cc
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 2c5ecd42585c..1171caf4ab81 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -123,6 +123,9 @@ in buildPythonPackage {
     "hyp2f1_test_case47"
     "hyp2f1_test_case3"
     "test_uint64_max"
+  ] ++ lib.optionals stdenv.isi686 [
+    "test_basic"          # see https://github.com/scipy/scipy/issues/12931
+    "test_x0_equals_Mb"   # see https://github.com/scipy/scipy/issues/17912
   ];
 
   doCheck = !(stdenv.isx86_64 && stdenv.isDarwin);
