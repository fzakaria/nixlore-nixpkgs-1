From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmni: drop
Date: Sat, 03 May 2025 03:18:31 +0000
Message-ID: <403802.patch.8ce4abb100ed@nixpkgs.nixlore.dev>
In-Reply-To: <403802@nixpkgs.nixlore.dev>
References: <403802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403802/commits/8ce4abb100ed8140bc79d0be74bc4ad7fc3a73d6
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmni/package.nix | 41 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/gm/gmni/package.nix

diff --git a/pkgs/by-name/gm/gmni/package.nix b/pkgs/by-name/gm/gmni/package.nix
deleted file mode 100644
index 47d3487767ae..000000000000
--- a/pkgs/by-name/gm/gmni/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromSourcehut,
-  bearssl,
-  scdoc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gmni";
-  version = "1.0";
-
-  src = fetchFromSourcehut {
-    owner = "~sircmpwn";
-    repo = "gmni";
-    rev = version;
-    sha256 = "sha256-3MFNAI/SfFigNfitfFs3o9kkz7JeEflMHiH7iJpLfi4=";
-  };
-
-  nativeBuildInputs = [ scdoc ];
-  buildInputs = [ bearssl ];
-
-  # Fix build on `gcc-13`:
-  #       inlined from 'xt_end_chain' at src/tofu.c:82:3,
-  #   ...-glibc-2.38-27-dev/include/bits/stdio2.h:54:10: error: '__builtin___snprintf_chk' specified bound 4 exceeds destination size 3 [-Werror=stringop-overflow]
-  #
-  # The overflow will not happen in practice, but `snprintf()` gets
-  # passed one more byte than available.
-  hardeningDisable = [ "fortify3" ];
-
-  meta = with lib; {
-    description = "Gemini client";
-    homepage = "https://git.sr.ht/~sircmpwn/gmni";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [
-      bsima
-      jb55
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 88f642fd6f50..eb025aa0c1b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -707,6 +707,7 @@ mapAliases {
   gg = go-graft; # Added 2025-03-07
   ghostwriter = makePlasma5Throw "ghostwriter"; # Added 2023-03-18
   git-codeowners = throw "'git-codeowners' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  gmni = throw "gmni has been removed as it is no longer maintained upstream"; # Added 2025-05-02
   gmp5 = throw "'gmp5' has been removed as it is unmaintained. Consider using 'gmp' instead"; # Added 2024-10-28
   gmpc = throw "'gmpc' has been removed due to lack of maintenance upstream. Consider using 'plattenalbum' instead"; # Added 2024-09-14
   gmtk = throw "'gmtk' has been removed due to lack of maintenance upstream"; # Added 2024-09-14
