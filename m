From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: fix missing pipewire symbols
Date: Tue, 17 Jun 2025 16:40:09 +0000
Message-ID: <417605.patch.97e59469b389@nixpkgs.nixlore.dev>
In-Reply-To: <417605@nixpkgs.nixlore.dev>
References: <417605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417605/commits/97e59469b389ce49f8760fa73bc6d97e39db75d1
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it is necessary to add pipewire to the LD_LIBRARY_PATH
wrapper, but this does seem to make it work again.

Fixes #409850
---
 pkgs/by-name/me/melonDS/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index abaf8a6089ff..2bdf04ad2177 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libpcap,
   libslirp,
+  pipewire,
   pkg-config,
   qt6,
   stdenv,
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
       "--prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [
           libpcap
+          pipewire
           wayland
         ]
       }"
