From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libjaylink: Switch over to Meson build system
Date: Wed, 19 Feb 2025 23:47:46 +0000
Message-ID: <383510.patch.b474c761ce5e@nixpkgs.nixlore.dev>
In-Reply-To: <383510@nixpkgs.nixlore.dev>
References: <383510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383510/commits/b474c761ce5eb1b94a0c1aabceeefadf220c9e15
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libjaylink/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
index 83094426194d..bb43ec4fc96d 100644
--- a/pkgs/by-name/li/libjaylink/package.nix
+++ b/pkgs/by-name/li/libjaylink/package.nix
@@ -1,8 +1,9 @@
 {
-  autoreconfHook,
   fetchFromGitLab,
   lib,
   libusb1,
+  meson,
+  ninja,
   nix-update-script,
   pkg-config,
   stdenv,
@@ -21,20 +22,20 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
+    ninja
     pkg-config
   ];
+
   buildInputs = [ libusb1 ];
 
   postPatch = ''
-    patchShebangs autogen.sh
-
     substituteInPlace contrib/60-libjaylink.rules \
       --replace-fail 'GROUP="plugdev"' 'GROUP="jlink"'
   '';
 
   postInstall = ''
-    install -Dm644 contrib/60-libjaylink.rules $out/lib/udev/rules.d/60-libjaylink.rules
+    install -Dm644 ../contrib/60-libjaylink.rules $out/lib/udev/rules.d/60-libjaylink.rules
   '';
 
   passthru.updateScript = nix-update-script { };
