From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP: ollama: add passthru.test.hasCudaObjects
Date: Sun, 27 Oct 2024 15:02:35 +0000
Message-ID: <351679.patch.b2d285874022@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679/commits/b2d285874022d574e8aef69b1a851cd72ed6929b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 78eda05aaf57..1d0eed2df12a 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -211,6 +211,9 @@ goBuild {
           inherit version;
           package = ollama;
         };
+        hasCudaObjects = cudaPackages.hasCudaObjects {
+          package = ollama-cuda;
+        };
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
         inherit ollama-rocm ollama-cuda;
