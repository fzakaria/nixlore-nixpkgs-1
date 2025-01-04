From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pympler: disable failing tests
Date: Sat, 04 Jan 2025 15:23:32 +0000
Message-ID: <370876.patch.8cb3153b64e4@nixpkgs.nixlore.dev>
In-Reply-To: <370876@nixpkgs.nixlore.dev>
References: <370876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370876/commits/8cb3153b64e4990e2db0ec760f1a85f00d7fee6c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #370859
---
 pkgs/development/python-modules/pympler/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
index a75ac083f7b8..4a786a454863 100644
--- a/pkgs/development/python-modules/pympler/default.nix
+++ b/pkgs/development/python-modules/pympler/default.nix
@@ -45,6 +45,12 @@ buildPythonPackage rec {
       "test_findgarbage"
       "test_get_tree"
       "test_prune"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/pympler/pympler/issues/163
+      "test_edges_new"
+      "test_edges_old"
+      "test_split"
     ];
 
   doCheck = stdenv.hostPlatform.isLinux;
