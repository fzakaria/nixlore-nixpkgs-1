From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama.tests: fix the eval
Date: Thu, 13 Jun 2024 08:28:16 +0000
Message-ID: <319518.patch.77eb9b4a8d26@nixpkgs.nixlore.dev>
In-Reply-To: <319518@nixpkgs.nixlore.dev>
References: <319518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319518/commits/77eb9b4a8d2693bafe9663355877e5823cacbbd5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `ollama.tests` eval fails as:
    $ nix build --no-link -f. ollama.tests
    Error:
           … in the right operand of the update (//) operator
             at pkgs/by-name/ol/ollama/package.nix:205:5:
              204|     };
              205|   } // stdenv.isLinux {
                 |     ^
              206|     inherit ollama-rocm ollama-cuda;

           error: attempt to call something which is not a function but a Boolean: true
           at pkgs/by-name/ol/ollama/package.nix:205:8:
              204|     };
              205|   } // stdenv.isLinux {
                 |        ^
              206|     inherit ollama-rocm ollama-cuda;
---
 pkgs/by-name/ol/ollama/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 41cf1cd2f3a5..56c8ad3e50a1 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -202,7 +202,7 @@ goBuild ((lib.optionalAttrs enableRocm {
       inherit version;
       package = ollama;
     };
-  } // stdenv.isLinux {
+  } // lib.optionalAttrs stdenv.isLinux {
     inherit ollama-rocm ollama-cuda;
   };
 
