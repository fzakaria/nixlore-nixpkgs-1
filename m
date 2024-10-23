From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.graphrag: fix build
Date: Wed, 23 Oct 2024 12:27:59 +0000
Message-ID: <350706.patch.29d2b67a128c@nixpkgs.nixlore.dev>
In-Reply-To: <350706@nixpkgs.nixlore.dev>
References: <350706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350706/commits/29d2b67a128c2dc6ac915e8adc08388ab765e1ae
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphrag/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/graphrag/default.nix b/pkgs/development/python-modules/graphrag/default.nix
index 0bc8f6f59dc0..49b00bfce45f 100644
--- a/pkgs/development/python-modules/graphrag/default.nix
+++ b/pkgs/development/python-modules/graphrag/default.nix
@@ -34,6 +34,7 @@
   nbformat,
   pytest-asyncio,
   pytestCheckHook,
+  protobuf,
 }:
 
 buildPythonPackage rec {
@@ -85,6 +86,10 @@ buildPythonPackage rec {
     umap-learn
   ];
 
+  nativeBuildInputs = [
+    protobuf
+  ];
+
   env.NUMBA_CACHE_DIR = "$TMPDIR";
 
   pythonImportsCheck = [ "graphrag" ];
