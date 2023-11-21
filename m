From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/34] gupnp_1_6: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:29 +0000
Message-ID: <269060.patch.98255710940c@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/98255710940c4f3a68d7b20c5fcb0e9832df60c3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gupnp/1.6.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/gupnp/1.6.nix b/pkgs/development/libraries/gupnp/1.6.nix
index eb33748c4589..d066328a5534 100644
--- a/pkgs/development/libraries/gupnp/1.6.nix
+++ b/pkgs/development/libraries/gupnp/1.6.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , meson
 , ninja
 , pkg-config
@@ -25,6 +26,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-ydxQ6MeLN5LRsObFxfUsk+k0XT2uKJHjEamTpXT1oE8=";
   };
 
+  patches = [
+    # Fix build against libxml2 2.12
+    (fetchpatch {
+      name = "libxml2-2.12-fix.patch";
+      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/00514fb62ebd341803fa44e26a6482a8c25dbd34.patch";
+      hash = "sha256-IfhjFwjlSaFBi58hjU52a6GC2PBJRQCYmmxVtp2GYTs=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
