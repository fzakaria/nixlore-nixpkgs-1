From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] citrix-workspace: fix build
Date: Mon, 28 Apr 2025 20:05:26 +0000
Message-ID: <402609.patch.7243ca9685ad@nixpkgs.nixlore.dev>
In-Reply-To: <402609@nixpkgs.nixlore.dev>
References: <402609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402609/commits/7243ca9685ad9ebb34097ddacaaa304d14764f28
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a change in libxml recently, create a compat link for the
version of the library being looked for, similar to others in
derivation.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../networking/remote/citrix-workspace/generic.nix    | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index e794bbb21854..02e62db39aff 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -87,6 +87,15 @@ let
     '';
   };
 
+  libxml2' = symlinkJoin {
+    name = "libxml2-backwards-compat";
+    nativeBuildInputs = [ makeWrapper ];
+    paths = [ (lib.getLib libxml2) ];
+    postBuild = ''
+      ln -sf $out/lib/libxml2.so $out/lib/libxml2.so.2
+    '';
+  };
+
 in
 
 stdenv.mkDerivation rec {
@@ -157,7 +166,7 @@ stdenv.mkDerivation rec {
     libsecret
     libsoup_2_4
     libvorbis
-    libxml2
+    libxml2'
     llvmPackages.libunwind
     libgbm
     nspr
