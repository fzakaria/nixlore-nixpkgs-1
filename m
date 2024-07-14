From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/77] haskellPackages.tasty_1_5_1: fix
Date: Sun, 14 Jul 2024 22:52:30 +0000
Message-ID: <327219.patch.9dc86a2318cb@nixpkgs.nixlore.dev>
In-Reply-To: <327219@nixpkgs.nixlore.dev>
References: <327219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327219/commits/9dc86a2318cb0bfc462476e14063aa67bc92c696
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1ec1d5d34451..e2ac70dd69a2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2851,6 +2851,27 @@ self: super: {
   # https://github.com/brandonchinn178/tasty-autocollect/issues/54
   tasty-autocollect = dontCheck super.tasty-autocollect;
 
+  # https://github.com/UnkindPartition/tasty/pull/420#issuecomment-2187406691
+  # Note also 1.5.1 was faux-revoked because of this. See
+  # https://github.com/UnkindPartition/tasty/issues/426
+  tasty_1_5_1 = lib.pipe super.tasty_1_5_1 [
+    (appendPatch
+      (fetchpatch2 {
+        name = "tasty-1.5.1-revert-cr-sufficient-to-clear-line";
+        url = "https://github.com/UnkindPartition/tasty/commit/b152a0bc63166a4592e1f3639ef09e78a43f2b57.diff";
+        hash = "sha256-tlFCyEnIp8geNlJSkye32tUOaPMwkdqLHBMzpAwSDVQ=";
+        revert = true;
+        stripLen = 1;
+      })
+    )
+    (overrideCabal
+      (drv: assert drv.revision == "1"; {
+          revision = null;
+          editedCabalFile = null;
+      })
+    )
+  ];
+
   postgrest = lib.pipe super.postgrest [
     # 2023-12-20: New version needs extra dependencies
     (addBuildDepends [ self.extra self.fuzzyset_0_2_4 self.cache self.timeit ])
