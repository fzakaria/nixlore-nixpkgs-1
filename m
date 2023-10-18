From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.buildEnv: support extending NIX_PYTHONPATH
Date: Wed, 18 Oct 2023 10:38:15 +0000
Message-ID: <261801.patch.2c5f9e6ea388@nixpkgs.nixlore.dev>
In-Reply-To: <261801@nixpkgs.nixlore.dev>
References: <261801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261801/commits/2c5f9e6ea388328f72f4057610aa599ce07699ea
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow devshells to extend `$NIX_PYTHONPATH`, to effectively support nested virtualenvs.

@moduon MT-1075

python3.buildEnv: beautify makeWrapper

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/python/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 55e86a8b9c36..ed766f473b1a 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -58,7 +58,7 @@ let
                   makeWrapper "$path/bin/$prg" "$out/bin/$prg" \
                     --set NIX_PYTHONPREFIX "$out" \
                     --set NIX_PYTHONEXECUTABLE ${pythonExecutable} \
-                    --set NIX_PYTHONPATH ${pythonPath} \
+                    --prefix NIX_PYTHONPATH : ${pythonPath} \
                     ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} \
                     ${lib.concatStringsSep " " makeWrapperArgs}
                 fi
