From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix dylib rpath on darwin
Date: Sun, 01 Jun 2025 21:52:02 +0000
Message-ID: <413053.patch.336b25b02980@nixpkgs.nixlore.dev>
In-Reply-To: <413053@nixpkgs.nixlore.dev>
References: <413053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413053/commits/336b25b02980a9494199a218afa435ce939d881f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the patch, Xephyr fails to start with:

Library not loaded: @rpath/libgallium-25.1.1.dylib

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/libraries/mesa/darwin.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index 5e7743f117b6..fb64f9e70d60 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -127,6 +127,10 @@ stdenv.mkDerivation {
 
   mesonBuildType = "release";
 
+  postFixup = ''
+    install_name_tool -add_rpath "$out/lib" "$out/lib/libGL.dylib"
+  '';
+
   passthru = {
     # needed to pass evaluation of bad platforms
     driverLink = throw "driverLink not supported on darwin";
