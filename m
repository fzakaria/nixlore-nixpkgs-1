From: "Justus Perlwitz" <hello@justus.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thc-hydra: --replace -> --replace-fail
Date: Tue, 20 Aug 2024 03:39:38 +0000
Message-ID: <335977.patch.5440e5426a2c@nixpkgs.nixlore.dev>
In-Reply-To: <335977@nixpkgs.nixlore.dev>
References: <335977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335977/commits/5440e5426a2c223ca46cbea1d86226b2ad90a845
X-GitHub-Login: justuswilhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--replace of substituteInPlace is deprecated
---
 pkgs/tools/security/thc-hydra/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/thc-hydra/default.nix b/pkgs/tools/security/thc-hydra/default.nix
index fc68205299fe..aa0e9fd8fb43 100644
--- a/pkgs/tools/security/thc-hydra/default.nix
+++ b/pkgs/tools/security/thc-hydra/default.nix
@@ -16,11 +16,11 @@ stdenv.mkDerivation rec {
     makeDirs = output: subDir: lib.concatStringsSep " " (map (path: lib.getOutput output path + "/" + subDir) buildInputs);
   in ''
     substituteInPlace configure \
-      --replace '$LIBDIRS' "${makeDirs "lib" "lib"}" \
-      --replace '$INCDIRS' "${makeDirs "dev" "include"}" \
-      --replace "/usr/include/math.h" "${lib.getDev stdenv.cc.libc}/include/math.h" \
-      --replace "libcurses.so" "libncurses.so" \
-      --replace "-lcurses" "-lncurses"
+      --replace-fail '$LIBDIRS' "${makeDirs "lib" "lib"}" \
+      --replace-fail '$INCDIRS' "${makeDirs "dev" "include"}" \
+      --replace-fail "/usr/include/math.h" "${lib.getDev stdenv.cc.libc}/include/math.h" \
+      --replace-fail "libcurses.so" "libncurses.so" \
+      --replace-fail "-lcurses" "-lncurses"
   '';
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-undef-prefix";
