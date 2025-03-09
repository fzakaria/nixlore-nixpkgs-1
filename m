From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvisual: drop
Date: Sun, 09 Mar 2025 15:10:01 +0000
Message-ID: <388447.patch.7a4e2d47eabb@nixpkgs.nixlore.dev>
In-Reply-To: <388447@nixpkgs.nixlore.dev>
References: <388447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388447/commits/7a4e2d47eabb4d6f033e640a6edb06da93bf3703
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisual/package.nix | 58 ---------------------------
 1 file changed, 58 deletions(-)
 delete mode 100644 pkgs/by-name/li/libvisual/package.nix

diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
deleted file mode 100644
index a2a559deccf2..000000000000
--- a/pkgs/by-name/li/libvisual/package.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  SDL,
-  autoreconfHook,
-  autoconf-archive,
-  glib,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libvisual";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "Libvisual";
-    repo = "libvisual";
-    rev = "libvisual-${version}";
-    hash = "sha256-bDnpQODXB2Z6hezVoh7c6cklp6qpyDzVBAnwZD8Gros=";
-  };
-
-  sourceRoot = "${src.name}/libvisual";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkg-config
-  ];
-  buildInputs = [
-    SDL
-    glib
-  ];
-
-  configureFlags =
-    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      # Remove when 0.5.x is published.
-      "--disable-lv-tool"
-    ]
-    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      "ac_cv_func_malloc_0_nonnull=yes"
-      "ac_cv_func_realloc_0_nonnull=yes"
-    ];
-
-  meta = {
-    description = "Abstraction library for audio visualisations";
-    homepage = "https://sourceforge.net/projects/libvisual/";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-  };
-}
