From: "Callie Cameron" <cjcameron7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11docker: 7.6.0 -> 7.6.0-unstable-2024-04-04
Date: Sat, 24 May 2025 15:36:16 +0000
Message-ID: <410563.patch.652683e8d034@nixpkgs.nixlore.dev>
In-Reply-To: <410563@nixpkgs.nixlore.dev>
References: <410563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410563/commits/652683e8d034baf40748d4fd165d1c9311450c86
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating x11docker to latest master for bugfixes. Also adding missing dependencies.

(cherry picked from commit 1dfce9060fa0a59098f985f915a765e1958ce3ed)
---
 pkgs/by-name/x1/x11docker/package.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index 56bedfc7e5e6..0c151a8f05c7 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -11,15 +11,23 @@
   ps,
   mount,
   iproute2,
+  python3,
+  jq,
+  wmctrl,
+  xdotool,
+  xclip,
+  xpra,
+  weston,
+  xwayland,
 }:
 stdenv.mkDerivation rec {
   pname = "x11docker";
-  version = "7.6.0";
+  version = "7.6.0-unstable-2024-04-04";
   src = fetchFromGitHub {
     owner = "mviereck";
     repo = "x11docker";
-    rev = "v${version}";
-    sha256 = "sha256-DehAWrEvoE/zWbfjQmF5Z7HTaQL5WMA/279Ee1Xm47g=";
+    rev = "cb29a996597839239e482409b895353b1097ce3b";
+    sha256 = "sha256-NYMr2XZ4m6uvuIGO+nzX2ksxtVLJL4zy/JebxeAvqD4=";
   };
   nativeBuildInputs = [ makeWrapper ];
 
@@ -41,6 +49,17 @@ stdenv.mkDerivation rec {
           xorg.xdpyinfo
           xorg.xhost
           xorg.xinit
+          python3
+          jq
+          xorg.libxcvt
+          wmctrl
+          xdotool
+          xclip
+          xpra
+          xorg.xrandr
+          xorg.xauth
+          weston
+          xwayland
         ]
       }"
   '';
