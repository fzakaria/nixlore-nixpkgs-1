From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.langgraph-checkpoint-sqlite: relax aiosqlite dependency
Date: Fri, 28 Mar 2025 16:09:10 +0000
Message-ID: <394038.patch.89b85364a3f4@nixpkgs.nixlore.dev>
In-Reply-To: <394038@nixpkgs.nixlore.dev>
References: <394038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394038/commits/89b85364a3f4b02886d643a580a7c618ee91e418
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langgraph-checkpoint-sqlite/default.nix               | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
index d701b54db3f2..7bd37f352d69 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-sqlite/default.nix
@@ -31,8 +31,12 @@ buildPythonPackage rec {
     langgraph-checkpoint
   ];
 
-  # Checkpoint clients are lagging behind langgraph-checkpoint
-  pythonRelaxDeps = [ "langgraph-checkpoint" ];
+  pythonRelaxDeps = [
+    "aiosqlite"
+
+    # Checkpoint clients are lagging behind langgraph-checkpoint
+    "langgraph-checkpoint"
+  ];
 
   pythonImportsCheck = [ "langgraph.checkpoint.sqlite" ];
 
