From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xgrammar: add aarch64-darwin support
Date: Thu, 10 Jul 2025 23:08:31 +0000
Message-ID: <424179.patch.b4d12025741c@nixpkgs.nixlore.dev>
In-Reply-To: <424179@nixpkgs.nixlore.dev>
References: <424179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424179/commits/b4d12025741c0e1eaa05ca75521223ad8ce388a6
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/development/python-modules/xgrammar/default.nix

Co-authored-by: Sarah Clark <seclark@nextquestion.net>
---
 .../python-modules/xgrammar/default.nix       | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index 6a1a1549293f..8ada40b95593 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -11,14 +11,13 @@
   scikit-build-core,
 
   # dependencies
-  mlx-lm,
   pydantic,
   sentencepiece,
   tiktoken,
   torch,
   transformers,
   triton,
-
+  mlx-lm,
   # tests
   pytestCheckHook,
   writableTmpDirAsHomeHook,
@@ -56,22 +55,20 @@ buildPythonPackage rec {
     torch
     transformers
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
-    triton
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    mlx-lm
-  ];
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform triton) triton
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform mlx-lm) mlx-lm;
 
   nativeCheckInputs = [
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
 
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux (toString [
-    # xgrammar hardcodes -flto=auto while using static linking, which can cause linker errors without this additional flag.
-    "-ffat-lto-objects"
-  ]);
+  NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isGNU [
+      # xgrammar hardcodes -flto=auto while using static linking, which can cause linker errors without this additional flag.
+      "-ffat-lto-objects"
+    ]
+  );
 
   disabledTests = [
     # You are trying to access a gated repo.
