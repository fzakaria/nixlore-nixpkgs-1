From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: Remove recursivePthLoader from Python wrapper
Date: Tue, 12 Dec 2023 00:23:17 +0000
Message-ID: <273673.patch.ce2a8dc6696a@nixpkgs.nixlore.dev>
In-Reply-To: <273673@nixpkgs.nixlore.dev>
References: <273673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273673/commits/ce2a8dc6696a1166427b48babd9124fcf48cff83
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module doesn't seem to be actually required.
I've manually tried executing all binaries in the `test` output and they still run fine.
---
 pkgs/by-name/bl/bluez/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index b87c84fe7f67..f23f333a79da 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     pythonPath = with python3.pkgs; [
       dbus-python
       pygobject3
-      recursive-pth-loader
     ];
   in
   ''
