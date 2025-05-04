From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clightd: 5.8 -> 5.9
Date: Sun, 04 May 2025 08:35:21 +0000
Message-ID: <404070.patch.184ded260b11@nixpkgs.nixlore.dev>
In-Reply-To: <404070@nixpkgs.nixlore.dev>
References: <404070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404070/commits/184ded260b11d284b23668f4296c7349519ce31f
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre was unused. There was no mention in the entire upstream repo history. There's also no mention of it during build output with it removed
---
 pkgs/applications/misc/clight/clightd.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
index cb9bdea22067..39d442fab648 100644
--- a/pkgs/applications/misc/clight/clightd.nix
+++ b/pkgs/applications/misc/clight/clightd.nix
@@ -12,7 +12,6 @@
   libusb1,
   libjpeg,
   libmodule,
-  pcre,
   libXdmcp,
   util-linux,
   libpthreadstubs,
@@ -23,6 +22,7 @@
   enableGamma ? true,
   libdrm,
   libXrandr,
+  libiio,
   wayland,
   enableScreen ? true,
   enableYoctolight ? true,
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation rec {
   pname = "clightd";
-  version = "5.8";
+  version = "5.9";
 
   src = fetchFromGitHub {
     owner = "FedeDP";
     repo = "Clightd";
     rev = version;
-    hash = "sha256-Lmno/TJVCQVNzfpKNZzuDf2OM6w6rbz+zJTr3zVo/CM=";
+    hash = "sha256-LOhBBd7QL5kH4TzMFgrh70C37WsFdsiKArP+tIEiPWo=";
   };
 
   # dbus-1.pc has datadir=/etc
@@ -81,8 +81,8 @@ stdenv.mkDerivation rec {
       libusb1
       libjpeg
       libmodule
+      libiio
 
-      pcre
       libXdmcp
       util-linux
       libpthreadstubs
