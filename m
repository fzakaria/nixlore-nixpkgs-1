From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sentence-transformers: disable load-sensitive test
Date: Wed, 09 Jul 2025 19:33:52 +0000
Message-ID: <423873.patch.e3d6443167af@nixpkgs.nixlore.dev>
In-Reply-To: <423873@nixpkgs.nixlore.dev>
References: <423873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423873/commits/e3d6443167af48ddcee4ad12e11b18111bbbd7de
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 fails under load.
---
 .../python-modules/sentence-transformers/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index bb205fa53f4b..33998db70e07 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -100,6 +100,10 @@ buildPythonPackage rec {
     "test_trainer"
     "test_trainer_invalid_column_names"
     "test_trainer_multi_dataset_errors"
+
+    # Assertion error: Sparse operations take too long
+    # (namely, load-sensitive test)
+    "test_performance_with_large_vectors"
   ];
 
   disabledTestPaths =
