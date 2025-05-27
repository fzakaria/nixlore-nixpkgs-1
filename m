From: "zenmaya" <maya@zenmaya.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspell: wrap aspell with data-dirs
Date: Tue, 27 May 2025 18:56:08 +0000
Message-ID: <411500.patch.52a23a959c44@nixpkgs.nixlore.dev>
In-Reply-To: <411500@nixpkgs.nixlore.dev>
References: <411500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411500/commits/52a23a959c4492ebf56d00f30f64cb768a5f2d09
X-GitHub-Login: zenMaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/aspell-with-dicts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aspell/aspell-with-dicts.nix b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
index a66e86bf77f9..16afeade6cd9 100644
--- a/pkgs/development/libraries/aspell/aspell-with-dicts.nix
+++ b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
@@ -30,7 +30,7 @@ buildEnv {
     pushd "${aspell}/bin"
     for prg in *; do
       if [ -f "$prg" ]; then
-        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --set ASPELL_CONF "dict-dir $out/lib/aspell"
+        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --set ASPELL_CONF "dict-dir $out/lib/aspell; data-dir $out/share/aspell"
       fi
     done
     popd
