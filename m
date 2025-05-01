From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu_xen: unbreak, add missing deps
Date: Thu, 01 May 2025 22:52:42 +0000
Message-ID: <403483.patch.f660e2475965@nixpkgs.nixlore.dev>
In-Reply-To: <403483@nixpkgs.nixlore.dev>
References: <403483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403483/commits/f660e24759658746dae1084c36de7d195c3a6101
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/295921651
---
 pkgs/applications/virtualization/qemu/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 1bb8bb429e64..6fc6de9afd7f 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -16,6 +16,8 @@
   lzo,
   snappy,
   libaio,
+  libGL,
+  libX11,
   libtasn1,
   gnutls,
   curl,
@@ -234,7 +236,11 @@ stdenv.mkDerivation (finalAttrs: {
       attr
       libaio
     ]
-    ++ lib.optionals xenSupport [ xen ]
+    ++ lib.optionals xenSupport [
+      xen
+      libGL
+      libX11
+    ]
     ++ lib.optionals cephSupport [ ceph ]
     ++ lib.optionals glusterfsSupport [
       glusterfs
