From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmutils-opt: 1.0 -> 1.0-unstable-2024-09-09
Date: Tue, 01 Jul 2025 18:40:46 +0000
Message-ID: <421578.patch.84d821e61541@nixpkgs.nixlore.dev>
In-Reply-To: <421578@nixpkgs.nixlore.dev>
References: <421578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421578/commits/84d821e615410402e0b42a429812b12ffb2950c6
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmutils-opt/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wm/wmutils-opt/package.nix b/pkgs/by-name/wm/wmutils-opt/package.nix
index 00142588d2e7..c5eb09c8e4c0 100644
--- a/pkgs/by-name/wm/wmutils-opt/package.nix
+++ b/pkgs/by-name/wm/wmutils-opt/package.nix
@@ -3,20 +3,24 @@
   stdenv,
   fetchFromGitHub,
   libxcb,
+  xorg,
 }:
 
 stdenv.mkDerivation rec {
   pname = "wmutils-opt";
-  version = "1.0";
+  version = "1.0-unstable-2024-09-09";
 
   src = fetchFromGitHub {
     owner = "wmutils";
     repo = "opt";
-    rev = "v${version}";
-    sha256 = "0gd05qsir1lnzfrbnfh08qwsryz7arwj20f886nqh41m87yqaljz";
+    rev = "77124e003246fce8027452d3ceb440893b18d374";
+    sha256 = "sha256-hRxuV4xBvgFLO1Mts4rSq3Z+hedr0ldf/JgUltywH+Y=";
   };
 
-  buildInputs = [ libxcb ];
+  buildInputs = [
+    libxcb
+    xorg.xcbutil
+  ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
