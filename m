From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virglrenderer: trim dependencies on darwin
Date: Thu, 09 Jan 2025 17:02:43 +0000
Message-ID: <372430.patch.7d88b09df75c@nixpkgs.nixlore.dev>
In-Reply-To: <372430@nixpkgs.nixlore.dev>
References: <372430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372430/commits/7d88b09df75c88d66a6f1d8597436a31b4c859c5
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/vi/virglrenderer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/virglrenderer/package.nix b/pkgs/by-name/vi/virglrenderer/package.nix
index cc23647d5fed..fc9f165f6369 100644
--- a/pkgs/by-name/vi/virglrenderer/package.nix
+++ b/pkgs/by-name/vi/virglrenderer/package.nix
@@ -29,12 +29,12 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      libGLU
       libepoxy
-      libX11
     ]
     ++ lib.optionals vaapiSupport [ libva ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGLU
+      libX11
       libdrm
       libgbm
     ];
