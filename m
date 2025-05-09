From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libei: add withSystemd option
Date: Fri, 09 May 2025 13:28:23 +0000
Message-ID: <405579.patch.42e93a8ac800@nixpkgs.nixlore.dev>
In-Reply-To: <405579@nixpkgs.nixlore.dev>
References: <405579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405579/commits/42e93a8ac8004bbcfd281c9a3d2ff1deb7c37dd4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream acknowledges the Basu alternative.
---
 pkgs/by-name/li/libei/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libei/package.nix b/pkgs/by-name/li/libei/package.nix
index 9dc3f0df4f30..454d0b91dfb3 100644
--- a/pkgs/by-name/li/libei/package.nix
+++ b/pkgs/by-name/li/libei/package.nix
@@ -11,6 +11,8 @@
   protobuf,
   protobufc,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  basu,
   buildPackages,
 }:
 let
@@ -38,8 +40,9 @@ stdenv.mkDerivation rec {
     libxkbcommon
     protobuf
     protobufc
-    systemd
+    (if withSystemd then systemd else basu)
   ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -56,6 +59,10 @@ stdenv.mkDerivation rec {
     ))
   ];
 
+  passthru = {
+    features = { inherit withSystemd; };
+  };
+
   postPatch = ''
     ln -s "${munit}" ./subprojects/munit
     patchShebangs ./proto/ei-scanner
