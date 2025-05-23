From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] transformers: add optional dependencies
Date: Fri, 23 May 2025 23:50:32 +0000
Message-ID: <410349.patch.1bc5c6451238@nixpkgs.nixlore.dev>
In-Reply-To: <410349@nixpkgs.nixlore.dev>
References: <410349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410349/commits/1bc5c64512388c16858a1cfbec7b61513c799850
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/transformers/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index b3da1a43d6d2..24b94e50d406 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -43,6 +43,7 @@
   optuna,
   ray,
   pydantic,
+  pyctcdecode,
   uvicorn,
   fastapi,
   starlette,
@@ -52,6 +53,7 @@
   pillow,
   timm,
   torchvision,
+  kenlm,
   av,
   sentencepiece,
 }:
@@ -87,9 +89,9 @@ buildPythonPackage rec {
     let
       audio = [
         librosa
-        # pyctcdecode
+        pyctcdecode
         phonemizer
-        # kenlm
+        kenlm
       ];
       vision = [ pillow ];
     in
