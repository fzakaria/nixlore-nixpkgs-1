From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-checkpoint: cleanup
Date: Thu, 22 May 2025 22:17:19 +0000
Message-ID: <409926.patch.15ad56d718b1@nixpkgs.nixlore.dev>
In-Reply-To: <409926@nixpkgs.nixlore.dev>
References: <409926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409926/commits/15ad56d718b126881097221c132a1f83e2e518b8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audited tests, removed unneded test disabling, simplified update regex.
---
 .../python-modules/langgraph-checkpoint/default.nix        | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
index 7409ddd404ed..f2cfee22c69f 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
@@ -53,15 +53,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # AssertionError
-    "test_serde_jsonplus"
-  ];
-
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "checkpoint==(\\d+\\.\\d+\\.\\d+)"
+      "checkpoint==([0-9.]+)"
     ];
   };
 
