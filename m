From: "Liam Hupfer" <liam@hpfr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] guix: Fix guile-ssh library load
Date: Wed, 25 Jun 2025 11:31:55 +0000
Message-ID: <419849.patch.756210d3d796@nixpkgs.nixlore.dev>
In-Reply-To: <419849@nixpkgs.nixlore.dev>
References: <419849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419849/commits/756210d3d796d58e453403851838f8db5227d156
X-GitHub-Login: LeSuisse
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
index 811af3efdeb1..d1806355d360 100644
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
 
