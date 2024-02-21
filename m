From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] kicad: use ninja
Date: Wed, 21 Feb 2024 02:12:47 +0000
Message-ID: <290338.patch.60a97f8c9b48@nixpkgs.nixlore.dev>
In-Reply-To: <290338@nixpkgs.nixlore.dev>
References: <290338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290338/commits/60a97f8c9b48d2e80bbe3ee6b5713aa029382923
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brings a ~33m build down to ~30m
  on a ryzen 3600 with 32G RAM
---
 pkgs/applications/science/electronics/kicad/base.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 3d674fa7f9ac..3fa80b0bcd2b 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , cmake
+, ninja
 , libGLU
 , libGL
 , zlib
@@ -131,6 +132,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    ninja
     doxygen
     graphviz
     pkg-config
