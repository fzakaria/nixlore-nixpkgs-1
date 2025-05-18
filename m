From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvwm2: fix build with GCC 14 ZHF #403336
Date: Sun, 18 May 2025 04:00:56 +0000
Message-ID: <408239.patch.75aaf7c003dd@nixpkgs.nixlore.dev>
In-Reply-To: <408239@nixpkgs.nixlore.dev>
References: <408239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408239/commits/75aaf7c003dd457bc94093173e8c93bee31c51ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3d97d08233f0db47e56a078f13ed1eaebcb0b7a)
---
 pkgs/by-name/fv/fvwm2/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 52b9f2059022..8f541fca0e75 100644
--- a/pkgs/by-name/fv/fvwm2/package.nix
+++ b/pkgs/by-name/fv/fvwm2/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "fvwmorg";
     repo = "fvwm";
-    rev = version;
+    tag = version;
     hash = "sha256-KcuX8las1n8UUE/BOHj7WOeZjva5hxgpFHtATMUk3bg=";
   };
 
@@ -67,6 +67,10 @@ stdenv.mkDerivation rec {
     "--disable-htmldoc"
   ];
 
+  # Fix build on GCC 14 (see https://github.com/fvwmorg/fvwm/pull/100)
+  # Will never be accepted as an upstream patch as FVWM2 is EOL
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion -Wno-error=incompatible-pointer-types";
+
   postFixup = ''
     wrapPythonPrograms
   '';
