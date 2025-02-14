From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passes: 0.9 -> 0.10
Date: Fri, 14 Feb 2025 14:19:41 +0000
Message-ID: <382066.patch.0272f39c2709@nixpkgs.nixlore.dev>
In-Reply-To: <382066@nixpkgs.nixlore.dev>
References: <382066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382066/commits/0272f39c2709397fb2cedb6380be3cf0bfbd8115
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pablo-s/passes/compare/v0.9...v0.10
(cherry picked from commit b90a52b475aad5c7c46f2878623e462e68c6361c)
---
 pkgs/by-name/pa/passes/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
index 102af396ff4b..c856dd3d6e71 100644
--- a/pkgs/by-name/pa/passes/package.nix
+++ b/pkgs/by-name/pa/passes/package.nix
@@ -18,23 +18,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "passes";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "pablo-s";
     repo = "passes";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RfoqIyqc9zwrWZ5RLhQl+6vTccbCTwtDcMlnWPCDOag=";
+    hash = "sha256-e6nHCOrb2PX47REr7sy80n1aTdMZ0c2QZlIIib4vll8=";
   };
 
   postPatch = ''
     substituteInPlace src/model/meson.build \
-      --replace /app/lib ${zint}/lib
-    substituteInPlace src/view/window.blp \
-      --replace reveal_flap reveal-flap
-    substituteInPlace build-aux/meson/postinstall.py \
-      --replace gtk-update-icon-cache gtk4-update-icon-cache
-    patchShebangs build-aux/meson/postinstall.py
+      --replace-fail /app/lib ${zint}/lib
   '';
 
   strictDeps = true;
