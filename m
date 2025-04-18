From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsnes2: fix build
Date: Fri, 18 Apr 2025 11:07:29 +0000
Message-ID: <399712.patch.3bc2ffdc0aac@nixpkgs.nixlore.dev>
In-Reply-To: <399712@nixpkgs.nixlore.dev>
References: <399712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399712/commits/3bc2ffdc0aac7ea1127adf55d7265958997fc514
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from
propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to
SDL_compat, which broke this build
---
 pkgs/applications/emulators/zsnes/2.x.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/zsnes/2.x.nix b/pkgs/applications/emulators/zsnes/2.x.nix
index 94cb5ad8e6e0..cc0ae95a1a27 100644
--- a/pkgs/applications/emulators/zsnes/2.x.nix
+++ b/pkgs/applications/emulators/zsnes/2.x.nix
@@ -6,6 +6,7 @@
   libGL,
   libGLU,
   libpng,
+  libX11,
   nasm,
   pkg-config,
   zlib,
@@ -18,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "zsnes";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-Xz+9YgMpnHyno7vP67aut4tIyG/gTn7SnU2FO2QMND0=";
   };
 
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libpng
+    libX11
     zlib
   ];
 
