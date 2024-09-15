From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: add cuda-merged to buildInputs
Date: Sun, 15 Sep 2024 18:58:39 +0000
Message-ID: <342127.patch.4b8711284895@nixpkgs.nixlore.dev>
In-Reply-To: <342127@nixpkgs.nixlore.dev>
References: <342127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342127/commits/4b8711284895989bc89c13eed746d622d218fb5e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 8519d7cd1287..c1451d42faae 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -141,6 +141,7 @@ goBuild (
     buildInputs =
       lib.optionals enableRocm (rocmLibs ++ [ libdrm ])
       ++ lib.optionals enableCuda [
+        cudaToolkit
         cudaPackages.cuda_cudart
         cudaPackages.cuda_cccl
         cudaPackages.libcublas
