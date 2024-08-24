From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.3.5 -> 0.3.8
Date: Sat, 24 Aug 2024 07:07:39 +0000
Message-ID: <336964.patch.9c1eff8077cd@nixpkgs.nixlore.dev>
In-Reply-To: <336964@nixpkgs.nixlore.dev>
References: <336964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336964/commits/9c1eff8077cde5e4e25c4890eccd72a1f9cf64af
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ollama/ollama/compare/v0.3.5...v0.3.8

Changelog: https://github.com/ollama/ollama/releases/tag/v0.3.8
---
 pkgs/by-name/ol/ollama/disable-lib-check.patch | 10 ----------
 pkgs/by-name/ol/ollama/package.nix             |  8 ++------
 2 files changed, 2 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/ol/ollama/disable-lib-check.patch

diff --git a/pkgs/by-name/ol/ollama/disable-lib-check.patch b/pkgs/by-name/ol/ollama/disable-lib-check.patch
deleted file mode 100644
index 8ce5fcb04e25..000000000000
--- a/pkgs/by-name/ol/ollama/disable-lib-check.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/llm/generate/gen_linux.sh
-+++ b/llm/generate/gen_linux.sh
-@@ -245,7 +245,6 @@
-     if [ $(cat "${BUILD_DIR}/bin/deps.txt" | wc -l ) -lt 8 ] ; then
-         cat "${BUILD_DIR}/bin/deps.txt"
-         echo "ERROR: deps file short"
--        exit 1
-     fi
-     compress
- fi
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 87a9a0af891a..f3e4fbe6e2f4 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -40,13 +40,13 @@ assert builtins.elem acceleration [
 let
   pname = "ollama";
   # don't forget to invalidate all hashes each update
-  version = "0.3.5";
+  version = "0.3.8";
 
   src = fetchFromGitHub {
     owner = "ollama";
     repo = "ollama";
     rev = "v${version}";
-    hash = "sha256-2lPOkpZ9AmgDFoIHKi+Im1AwXnTxSY3LLtyui1ep3Dw=";
+    hash = "sha256-T7xOImZ1tdTA0JNHqQXYFBVV/78l/HOhn7TpyxsaPoQ=";
     fetchSubmodules = true;
   };
 
@@ -63,7 +63,6 @@ let
     (preparePatch "05-default-pretokenizer.diff" "sha256-PQ0DgfzycUQ8t6S6/yjsMHHx/nFJ0w8AH6afv5Po89w=")
     (preparePatch "06-embeddings.diff" "sha256-lqg2SI0OapD9LCoAG6MJW6HIHXEmCTv7P75rE9yq/Mo=")
     (preparePatch "07-clip-unicode.diff" "sha256-1qMJoXhDewxsqPbmi+/7xILQfGaybZDyXc5eH0winL8=")
-    (preparePatch "08-pooling.diff" "sha256-7meKWbr06lbVrtxau0AU9BwJ88Z9svwtDXhmHI+hYBk=")
     (preparePatch "09-lora.diff" "sha256-tNtI3WHHjBq+PJZGJCBsXHa15dlNJeJm+IiaUbFC0LE=")
     (preparePatch "11-phi3-sliding-window.diff" "sha256-VbcR4SLa9UXoh8Jq/bPVBerxfg68JZyWALRs7fz7hEs=")
   ];
@@ -179,9 +178,6 @@ goBuild (
       # this also disables necessary patches contained in `ollama/llm/patches/`
       # those patches are added to `llamacppPatches`, and reapplied here in the patch phase
       ./disable-git.patch
-      # disable a check that unnecessarily exits compilation during rocm builds
-      # since `rocmPath` is in `LD_LIBRARY_PATH`, ollama uses rocm correctly
-      ./disable-lib-check.patch
     ] ++ llamacppPatches;
     postPatch = ''
       # replace inaccurate version number with actual release version
