From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: fix missing pipewire symbols
Date: Wed, 18 Jun 2025 09:08:03 +0000
Message-ID: <417783.patch.aafef200482d@nixpkgs.nixlore.dev>
In-Reply-To: <417783@nixpkgs.nixlore.dev>
References: <417783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417783/commits/aafef200482d56d9d43247dc430c07f7a1b910a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it is necessary to add pipewire to the LD_LIBRARY_PATH
wrapper, but this does seem to make it work again.

Fixes #409850

(cherry picked from commit 97e59469b389ce49f8760fa73bc6d97e39db75d1)
---
 pkgs/by-name/me/melonDS/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index 096e3ad8d8f4..f92da2ea7ffd 100644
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
