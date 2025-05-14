From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virglrenderer: fix cross
Date: Wed, 14 May 2025 07:28:53 +0000
Message-ID: <406960.patch.133a6d32dc56@nixpkgs.nixlore.dev>
In-Reply-To: <406960@nixpkgs.nixlore.dev>
References: <406960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406960/commits/133a6d32dc56e3f38ad09331d901640665bf81bb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.withPackages doesn't splice properly.
---
 pkgs/by-name/vi/virglrenderer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index f6e57ea1d598..69e81b43b03d 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   pkg-config,
-  python3,
+  buildPackages,
   libGLU,
   libepoxy,
   libX11,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    (python3.withPackages (ps: [
+    (buildPackages.python3.withPackages (ps: [
       ps.pyyaml
     ]))
   ];
