From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.diff-match-patch: 20230430 -> 20241021
Date: Tue, 22 Oct 2024 10:08:10 +0000
Message-ID: <350447.patch.caf7fa14fa8a@nixpkgs.nixlore.dev>
In-Reply-To: <350447@nixpkgs.nixlore.dev>
References: <350447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350447/commits/caf7fa14fa8a6f8f2aa00b4f999d778a4a0c1d44
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/diff-match-patch-python/diff-match-patch/releases/tag/v20241021
---
 .../python-modules/diff-match-patch/default.nix       | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/diff-match-patch/default.nix b/pkgs/development/python-modules/diff-match-patch/default.nix
index 7c7936ec8816..a794308df314 100644
--- a/pkgs/development/python-modules/diff-match-patch/default.nix
+++ b/pkgs/development/python-modules/diff-match-patch/default.nix
@@ -8,15 +8,16 @@
 
 buildPythonPackage rec {
   pname = "diff-match-patch";
-  version = "20230430";
-  format = "pyproject";
+  version = "20241021";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-lTAZzbnJ0snke1sSvP889HRvxFmOtAYHb6H8J+ah8Vw=";
+    pname = "diff_match_patch";
+    inherit version;
+    hash = "sha256-vq5XqZ+kgIRTKTXuKWi4Zh24YYYuyCxvIfSs3W2DUHM=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  dependencies = [ flit-core ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
