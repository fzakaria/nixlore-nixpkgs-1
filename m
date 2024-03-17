From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/72] Remove dead code
Date: Sun, 17 Mar 2024 07:48:00 +0000
Message-ID: <296581.patch.af93d00449eb@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/af93d00449eb7b1605b05d7a1199f30dd4c964c0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/by-name/bmakeMinimal.nix      | 24 -------------------
 1 file changed, 24 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
index 80991fa13db9..b5821d941635 100644
--- a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
@@ -19,30 +19,6 @@ mkDerivation {
     patchShebangs configure
     # make needs this to pick up our sys make files
     export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\""
-
-    # Copied from netbsd. we need to prevent it from trying to adjust the permissions of installed files.
-    #set +e
-    #find $BSDSRCDIR -print0 -name '*.mk' | while IFS= read -r -d "" f; do
-    #  echo $f
-    #  substituteInPlace "$f" \
-    #    --replace '-o ''${DOCOWN}' "" \
-    #    --replace '-g ''${DOCGRP}' "" \
-    #    --replace '-o ''${BINOWN}' "" \
-    #    --replace '-g ''${BINGRP}' "" \
-    #    --replace '-o ''${RUMPBINOWN}' "" \
-    #    --replace '-g ''${RUMPBINGRP}' "" \
-    #    --replace '-o ''${DEBUGOWN}' "" \
-    #    --replace '-g ''${DEBUGGRP}' "" \
-    #    --replace '-o ''${KMODULEOWN}' "" \
-    #    --replace '-g ''${KMODULEGRP}' "" \
-    #    --replace '-o ''${LIBOWN}' "" \
-    #    --replace '-g ''${LIBGRP}' "" \
-    #    --replace '-o ''${MANOWN}' "" \
-    #    --replace '-g ''${MANGRP}' "" \
-    #    --replace '-o ''${NLSOWN}' "" \
-    #    --replace '-g ''${NLSGRP}' ""
-    #done
-    #set -e
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
       --replace '-Wl,--fatal-warnings' "" \
