From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiomultiprocess: Fix for python 3.12
Date: Thu, 05 Sep 2024 15:04:35 +0000
Message-ID: <339823.patch.05509c7da079@nixpkgs.nixlore.dev>
In-Reply-To: <339823@nixpkgs.nixlore.dev>
References: <339823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339823/commits/05509c7da079584f656369c5f1bb3776c1b069dc
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomultiprocess/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiomultiprocess/default.nix b/pkgs/development/python-modules/aiomultiprocess/default.nix
index f07b225890a5..b1fc1479b7f3 100644
--- a/pkgs/development/python-modules/aiomultiprocess/default.nix
+++ b/pkgs/development/python-modules/aiomultiprocess/default.nix
@@ -32,6 +32,8 @@ buildPythonPackage rec {
     "test_pool_worker_exceptions"
     "test_pool_worker_max_tasks"
     "test_pool_worker_stop"
+    # error message changed with python 3.12
+    "test_spawn_method"
   ];
 
   pythonImportsCheck = [ "aiomultiprocess" ];
