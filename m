From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] amtk: Propagate glib and gtk3
Date: Sun, 31 Dec 2023 11:44:00 +0000
Message-ID: <277896.patch.c391bdeedc95@nixpkgs.nixlore.dev>
In-Reply-To: <277896@nixpkgs.nixlore.dev>
References: <277896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277896/commits/c391bdeedc95768003174ef3e98372a04e1960a6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are required by amtk-5.pc.
---
 pkgs/development/libraries/amtk/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
index 86d5a038a3f2..405754744345 100644
--- a/pkgs/development/libraries/amtk/default.nix
+++ b/pkgs/development/libraries/amtk/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, glib
 , gtk3
 , meson
 , mesonEmulatorHook
@@ -38,7 +39,9 @@ stdenv.mkDerivation rec {
     mesonEmulatorHook
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
+    # Required by amtk-5.pc
+    glib
     gtk3
   ];
 
