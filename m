From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] gmnisrv: drop
Date: Fri, 20 Jun 2025 20:50:22 +0000
Message-ID: <418539.patch.44725c494404@nixpkgs.nixlore.dev>
In-Reply-To: <418539@nixpkgs.nixlore.dev>
References: <418539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418539/commits/44725c49440498a0b7f08ff8daf9d944c8ee1a1e
X-GitHub-Login: leeaustinadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with gcc 14, unmaintained upstream for 2 years.

Link to upstream: https://git.sr.ht/~sircmpwn/gmnisrv

(cherry picked from commit cd7501745a6a995a5f2b52ddb3114e52342e8d47)
---
 pkgs/by-name/gm/gmnisrv/package.nix | 52 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/gm/gmnisrv/package.nix

diff --git a/pkgs/by-name/gm/gmnisrv/package.nix b/pkgs/by-name/gm/gmnisrv/package.nix
deleted file mode 100644
index 52e3feb60491..000000000000
--- a/pkgs/by-name/gm/gmnisrv/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromSourcehut,
-  pkg-config,
-  openssl,
-  mailcap,
-  scdoc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gmnisrv";
-  version = "1.0";
-
-  src = fetchFromSourcehut {
-    owner = "~sircmpwn";
-    repo = "gmnisrv";
-    rev = version;
-    sha256 = "sha256-V9HXXYQIo3zeqZjJEn+dhemNg6AU+ee3FRmBmXgLuYQ=";
-  };
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=deprecated-declarations"
-  ];
-
-  postPatch = ''
-    substituteInPlace config.sh \
-      --replace "pkg-config" "${stdenv.cc.targetPrefix}pkg-config"
-  '';
-
-  MIMEDB = "${mailcap}/etc/mime.types";
-  nativeBuildInputs = [
-    pkg-config
-    scdoc
-  ];
-  buildInputs = [
-    openssl
-    mailcap
-  ];
-
-  meta = with lib; {
-    description = "Simple Gemini protocol server";
-    mainProgram = "gmnisrv";
-    homepage = "https://git.sr.ht/~sircmpwn/gmnisrv";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [
-      bsima
-      jb55
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 76e17ea78c81..1cfd9b3520ba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -767,6 +767,7 @@ mapAliases {
   glfw-wayland-minecraft = glfw3-minecraft; # Added 2024-05-08
   glxinfo = mesa-demos; # Added 2024-07-04
   gmailieer = throw "'gmailieer' has been renamed to/replaced by 'lieer'"; # Converted to throw 2024-10-17
+  gmnisrv = throw "'gmnisrv' has been removed due to lack of maintenance upstream"; # Added 2025-06-07
   gmp4 = throw "'gmp4' is end-of-life, consider using 'gmp' instead"; # Added 2024-12-24
   gnatboot11 = gnat-bootstrap11;
   gnatboot12 = gnat-bootstrap12;
