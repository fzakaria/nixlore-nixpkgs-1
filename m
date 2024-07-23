From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ollama: move the assert after the top level parameters
Date: Tue, 23 Jul 2024 08:17:29 +0000
Message-ID: <329353.patch.91704c4b2513@nixpkgs.nixlore.dev>
In-Reply-To: <329353@nixpkgs.nixlore.dev>
References: <329353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329353/commits/91704c4b2513ec103f4d957ec6a243190d8fafed
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 7b1f2c88e92e..c325192a583b 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -30,6 +30,13 @@
   acceleration ? null,
 }:
 
+assert builtins.elem acceleration [
+  null
+  false
+  "rocm"
+  "cuda"
+];
+
 let
   pname = "ollama";
   # don't forget to invalidate all hashes each update
@@ -69,18 +76,11 @@ let
       extraPrefix = "llm/llama.cpp/";
     };
 
-  accelIsValid = builtins.elem acceleration [
-    null
-    false
-    "rocm"
-    "cuda"
-  ];
   validateFallback = lib.warnIf (config.rocmSupport && config.cudaSupport) (lib.concatStrings [
     "both `nixpkgs.config.rocmSupport` and `nixpkgs.config.cudaSupport` are enabled, "
     "but they are mutually exclusive; falling back to cpu"
   ]) (!(config.rocmSupport && config.cudaSupport));
   shouldEnable =
-    assert accelIsValid;
     mode: fallback: (acceleration == mode) || (fallback && acceleration == null && validateFallback);
 
   rocmRequested = shouldEnable "rocm" config.rocmSupport;
