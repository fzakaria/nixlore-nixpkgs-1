From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0-unstable-2024-10-02 -> 0-unstable-2024-10-03
Date: Fri, 04 Oct 2024 21:05:26 +0000
Message-ID: <346514.patch.906aac8cae6d@nixpkgs.nixlore.dev>
In-Reply-To: <346514@nixpkgs.nixlore.dev>
References: <346514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346514/commits/906aac8cae6d2b38dd110152fe5277f2c422c449
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 21 ++++-----------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index ead32ff3b121..a58e248c2d76 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -6,32 +6,19 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "exo";
-  version = "0-unstable-2024-10-02";
+  version = "0-unstable-2024-10-03";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "2654f290c3179aa143960e336e8985a8b6f6b72b";
-    hash = "sha256-jaIeK3sn6Swi20DNnvDtSAIt3DXIN0OQDiozNUHqtjs=";
+    rev = "2b9dec20eb25f8708455e13eabc744d653b7a286";
+    hash = "sha256-Iz65bs/ntTrxcifrPemAlK8zVjbwQfXsnUlcE1r4E/A=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
-  pythonRelaxDeps = [
-    "aiohttp"
-    "aiofiles"
-    "blobfile"
-    "grpcio-tools"
-    "huggingface-hub"
-    "numpy"
-    "protobuf"
-    "pynvml"
-    "safetensors"
-    "tenacity"
-    "tokenizers"
-    "transformers"
-  ];
+  pythonRelaxDeps = true;
 
   pythonRemoveDeps = [ "uuid" ];
 
