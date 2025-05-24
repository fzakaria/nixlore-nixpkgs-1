From: "Liam Hupfer" <liam@hpfr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] guix: Fix guile-ssh library load
Date: Sat, 24 May 2025 07:05:38 +0000
Message-ID: <410422.patch.c92e98ff0ee3@nixpkgs.nixlore.dev>
In-Reply-To: <410422@nixpkgs.nixlore.dev>
References: <410422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410422/commits/c92e98ff0ee39688c914f57de85064ad72058eb1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guile-ssh ships with a foreign library loaded at runtime. Most Guile
modules using foreign libraries template the location and substitute an
absolute path at configure time, but guile-ssh currently does not. Set
GUILE_EXTENSIONS_PATH in the wrapper so Guix can dlopen libguile-ssh.so.

(cherry picked from commit 8892a5dcb6b19b304f6d1aa1dc2b0b3fba3e5b78)
---
 pkgs/by-name/gu/guix/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
index feb26b3ea606..88d0c5ba4a5a 100644
--- a/pkgs/by-name/gu/guix/package.nix
+++ b/pkgs/by-name/gu/guix/package.nix
@@ -146,7 +146,8 @@ stdenv.mkDerivation rec {
     for f in $out/bin/*; do
       wrapProgram $f \
         --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
-        --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
+        --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH" \
+        --prefix GUILE_EXTENSIONS_PATH : "${guile-ssh}/lib/guile/3.0/extensions:$GUILE_EXTENSIONS_PATH"
     done
   '';
 
