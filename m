From: "Dino A. Dai Zovi" <ddz@theta44.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: add libcbor to enable building nitro-enclave machine type
Date: Sun, 20 Apr 2025 18:17:08 +0000
Message-ID: <400365.patch.83e4c3979cf7@nixpkgs.nixlore.dev>
In-Reply-To: <400365@nixpkgs.nixlore.dev>
References: <400365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400365/commits/83e4c3979cf7085849c3a418ee6622c8845d00d2
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qemu 9.2.0 enables the nitro-enclave machine type by default but
it is not enabled in the nixpkgs build because it requires libcbor.
---
 pkgs/applications/virtualization/qemu/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 7c9d5c30312a..23c576ad47b3 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -31,6 +31,7 @@
   libcap_ng,
   socat,
   libslirp,
+  libcbor,
   apple-sdk_13,
   darwinMinVersionHook,
   rez,
@@ -199,6 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
       snappy
       libtasn1
       libslirp
+      libcbor
     ]
     ++ lib.optionals (!userOnly) [ curl ]
     ++ lib.optionals ncursesSupport [ ncurses ]
