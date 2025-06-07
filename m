From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2048: drop
Date: Sat, 07 Jun 2025 02:19:17 +0000
Message-ID: <414619.patch.ba4aba08b363@nixpkgs.nixlore.dev>
In-Reply-To: <414619@nixpkgs.nixlore.dev>
References: <414619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414619/commits/ba4aba08b3631a74a0fa09415837560fa3d87c92
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n2/n2048/package.nix | 43 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/n2/n2048/package.nix

diff --git a/pkgs/by-name/n2/n2048/package.nix b/pkgs/by-name/n2/n2048/package.nix
deleted file mode 100644
index e28b685d9f52..000000000000
--- a/pkgs/by-name/n2/n2048/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ncurses,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "n2048";
-  version = "0.1";
-
-  src = fetchurl {
-    url = "http://www.dettus.net/n2048/n2048_v${finalAttrs.version}.tar.gz";
-    hash = "sha256-c4bHWmdQuwyRXIm/sqw3p71pMv6VLAzIuUTaDHIWn6A=";
-  };
-
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error=implicit-function-declaration"
-    ];
-  };
-
-  buildInputs = [
-    ncurses
-  ];
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-  ];
-
-  preInstall = ''
-    mkdir -p "$out"/{share/man,bin}
-  '';
-
-  meta = {
-    description = "Console implementation of 2048 game";
-    mainProgram = "n2048";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.linux;
-    homepage = "http://www.dettus.net/n2048/";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 096df1a9a019..bdfad72c0b0f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1286,6 +1286,7 @@ mapAliases {
 
   ### N ###
 
+  n2048 = throw "'n2048' has been removed due to lack of maintenance upstream. Consider using '_2048-in-terminal'."; # Added 2025-06-07
   ncdu_2 = ncdu; # Added 2022-07-22
   neocities-cli = neocities; # Added 2024-07-31
   neocomp = throw "neocomp has been remove because it fails to build and was unmaintained upstream"; # Added 2025-04-28
