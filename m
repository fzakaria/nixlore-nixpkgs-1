From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: add withSystemd option
Date: Sun, 11 May 2025 07:38:17 +0000
Message-ID: <406097.patch.f674a1495ef6@nixpkgs.nixlore.dev>
In-Reply-To: <406097@nixpkgs.nixlore.dev>
References: <406097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406097/commits/f674a1495ef60667dcd66953df5b7a72ab5e18a2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-utils/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 532f87fecf11..dffb1cb41bbe 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -26,14 +26,17 @@
   libxml2,
   enablePython ? true,
   enableLdap ? true,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 let
-  statdPath = lib.makeBinPath [
-    systemd
-    util-linux
-    coreutils
-  ];
+  statdPath = lib.makeBinPath (
+    [
+      util-linux
+      coreutils
+    ]
+    ++ lib.optional withSystemd systemd
+  );
 in
 
 stdenv.mkDerivation rec {
