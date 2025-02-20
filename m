From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libftdi1: Grant seat sessions access to FTDI devices
Date: Thu, 20 Feb 2025 02:11:54 +0000
Message-ID: <383534.patch.cc4296617020@nixpkgs.nixlore.dev>
In-Reply-To: <383534@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534/commits/cc4296617020886e3541d9a9c21e9f3d0389f4e3
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply uaccess to the udev rules granting seat sessions access to the
devices. Change the rule priority to 60 since they need to be processed
before 73-seat-late.rules. uaccess does not conflict with group/mode
configurations.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libftdi1/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index be4cb1888e45..c625eed3b4fd 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -74,11 +74,14 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace packages/99-libftdi.rules \
       --replace-fail 'GROUP="plugdev"' 'GROUP="ftdi"'
+
+    substituteInPlace packages/99-libftdi.rules \
+      --replace-fail 'GROUP="ftdi"' 'GROUP="ftdi", TAG+="uaccess"'
   '';
 
   postInstall =
     ''
-      install -Dm644 ../packages/99-libftdi.rules "$out/etc/udev/rules.d/99-libftdi.rules"
+      install -Dm644 ../packages/99-libftdi.rules "$out/etc/udev/rules.d/60-libftdi.rules"
     ''
     + optionalString docSupport ''
       cp -r doc/man "$out/share/"
