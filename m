From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] i3xrocks: init at 1.3.6-1
Date: Mon, 10 Mar 2025 08:54:16 +0000
Message-ID: <388629.patch.73a263a760ca@nixpkgs.nixlore.dev>
In-Reply-To: <388629@nixpkgs.nixlore.dev>
References: <388629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388629/commits/73a263a760ca35e6c45a59270e14c9fac82bd148
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3xrocks/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/i3/i3xrocks/package.nix b/pkgs/by-name/i3/i3xrocks/package.nix
index a071a6254d19..e0dcee67e2e5 100644
--- a/pkgs/by-name/i3/i3xrocks/package.nix
+++ b/pkgs/by-name/i3/i3xrocks/package.nix
@@ -6,7 +6,8 @@
   automake,
   pkg-config,
   xcbutilxrm,
-  xorg,
+  xcbutil,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "regolith-linux";
     repo = "i3xrocks";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-qZWuYRwgSNVURxaZDzBU6yUcpIMUeGZg3HXlI8KzyX4=";
   };
 
@@ -25,20 +26,12 @@ stdenv.mkDerivation rec {
     automake
     pkg-config
     xcbutilxrm
-    xorg.xcbutil
+    xcbutil
+    autoreconfHook
   ];
 
-  configurePhase = ''
-    ./autogen.sh
-    ./configure --prefix=$out
-  '';
-
-  buildPhase = ''
-    make
-  '';
-
   meta = {
-    description = "A fork of i3blocks that can read Xresources";
+    description = "Fork of i3blocks that can read Xresources";
     homepage = "https://github.com/regolith-linux/i3xrocks";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ sandptel ];
