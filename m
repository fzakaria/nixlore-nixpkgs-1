From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.colbert-ai: mark as broken on darwin
Date: Mon, 24 Mar 2025 22:18:30 +0000
Message-ID: <392891.patch.a1f1ad4c4f76@nixpkgs.nixlore.dev>
In-Reply-To: <392891@nixpkgs.nixlore.dev>
References: <392891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392891/commits/a1f1ad4c4f761a13f900175157b619d7da0bd250
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colbert-ai/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
index 5b4ebfdeb2c4..8d949efde7e2 100644
--- a/pkgs/development/python-modules/colbert-ai/default.nix
+++ b/pkgs/development/python-modules/colbert-ai/default.nix
@@ -74,5 +74,10 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       bachp
     ];
+    badPlatforms = [
+      # `import torch.distributed.tensor` fails on darwin:
+      # ModuleNotFoundError: No module named 'torch._C._distributed_c10d'; 'torch._C' is not a packag
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 }
