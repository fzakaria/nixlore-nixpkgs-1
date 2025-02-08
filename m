From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giac: fix broken symlink from doc to out
Date: Sat, 08 Feb 2025 18:42:18 +0000
Message-ID: <380425.patch.7e0adfaceafa@nixpkgs.nixlore.dev>
In-Reply-To: <380425@nixpkgs.nixlore.dev>
References: <380425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380425/commits/7e0adfaceafaa6ed2ee00b9f158ccf7137babb69
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giac/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/giac/package.nix b/pkgs/by-name/gi/giac/package.nix
index 454c85eb418c..cf218da403a0 100644
--- a/pkgs/by-name/gi/giac/package.nix
+++ b/pkgs/by-name/gi/giac/package.nix
@@ -209,7 +209,9 @@ stdenv.mkDerivation rec {
 
       if [ -n "$doc" ]; then
         mkdir -p "$doc/share/giac"
+        # $out/share/giac/doc/aide_cas is a symlink to ../aide_cas
         mv "$out/share/giac/doc" "$doc/share/giac"
+        ln -sf "$out/share/giac/aide_cas" "$doc/share/giac/doc/aide_cas"
         mv "$out/share/giac/examples" "$doc/share/giac"
       fi
     ''
