From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgadu: drop
Date: Sat, 17 May 2025 13:29:54 +0000
Message-ID: <407956.patch.02d8fa9fecc1@nixpkgs.nixlore.dev>
In-Reply-To: <407956@nixpkgs.nixlore.dev>
References: <407956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407956/commits/02d8fa9fecc1d8a0016b8b013863bba96f7c0038
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has been dormant for 5 years and no longer compile with the
latest `protobuf-c` version. Its sole dependent, Kadu, used to be in
Nixpkgs, but was removed in 2017 (see commit 6236dd8).
---
 pkgs/by-name/li/libgadu/package.nix | 32 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgadu/package.nix

diff --git a/pkgs/by-name/li/libgadu/package.nix b/pkgs/by-name/li/libgadu/package.nix
deleted file mode 100644
index 32cb229b441b..000000000000
--- a/pkgs/by-name/li/libgadu/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  zlib,
-  protobufc,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgadu";
-  version = "1.12.2";
-
-  src = fetchFromGitHub {
-    owner = "wojtekka";
-    repo = pname;
-    rev = version;
-    sha256 = "1s16cripy5w9k12534qb012iwc5m9qcjyrywgsziyn3kl3i0aa8h";
-  };
-
-  propagatedBuildInputs = [ zlib ];
-  buildInputs = [ protobufc ];
-  nativeBuildInputs = [ autoreconfHook ];
-
-  meta = {
-    description = "Library to deal with gadu-gadu protocol (most popular polish IM protocol)";
-    homepage = "https://libgadu.net/index.en.html";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.lgpl21;
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 73f376d1881a..3a39f0e4b1ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -976,6 +976,7 @@ mapAliases {
   libbitcoin-protocol = throw "libbitcoin-protocol has been removed as it required an obsolete version of Boost and had no maintainer in Nixpkgs"; # Added 2024-11-24
   libchop = throw "libchop has been removed due to failing to build and being unmaintained upstream"; # Added 2025-05-02
   libdwg = throw "libdwg has been removed as upstream is unmaintained, the code doesn't build without significant patches, and the package had no reverse dependencies"; # Added 2024-12-28
+  libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
   libgcrypt_1_8 = throw "'libgcrypt_1_8' is end-of-life. Consider using 'libgcrypt' instead"; # Added 2025-01-05
   libgda = lib.warnOnInstantiate "‘libgda’ has been renamed to ‘libgda5’" libgda5; # Added 2025-01-21
   libgme = game-music-emu; # Added 2022-07-20
