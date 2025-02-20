From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libftdi1: Replace `plugdev` with `ftdi` group in udev rules
Date: Thu, 20 Feb 2025 02:11:53 +0000
Message-ID: <383534.patch.46e5f157485b@nixpkgs.nixlore.dev>
In-Reply-To: <383534@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534/commits/46e5f157485b5185f6a95feb72d3c27168b29c84
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unusual and discouraged to use the plugdev group in NixOS. Instead,
grant read-write access to members from the ftdi group.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libftdi1/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index 8d74ed67f2e6..be4cb1888e45 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -71,10 +71,14 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ libusb1 ];
 
+  postPatch = ''
+    substituteInPlace packages/99-libftdi.rules \
+      --replace-fail 'GROUP="plugdev"' 'GROUP="ftdi"'
+  '';
+
   postInstall =
     ''
-      mkdir -p "$out/etc/udev/rules.d/"
-      cp ../packages/99-libftdi.rules "$out/etc/udev/rules.d/"
+      install -Dm644 ../packages/99-libftdi.rules "$out/etc/udev/rules.d/99-libftdi.rules"
     ''
     + optionalString docSupport ''
       cp -r doc/man "$out/share/"
