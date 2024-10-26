From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkgreet: fix cross-compilation
Date: Sat, 26 Oct 2024 16:31:56 +0000
Message-ID: <351481.patch.5b5e9be6abe8@nixpkgs.nixlore.dev>
In-Reply-To: <351481@nixpkgs.nixlore.dev>
References: <351481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351481/commits/5b5e9be6abe8f61ff6bfe8f70b7160aad8a209f6
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/applications/display-managers/greetd/gtkgreet.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/greetd/gtkgreet.nix b/pkgs/applications/display-managers/greetd/gtkgreet.nix
index 10389c262742..652459e9715e 100644
--- a/pkgs/applications/display-managers/greetd/gtkgreet.nix
+++ b/pkgs/applications/display-managers/greetd/gtkgreet.nix
@@ -24,11 +24,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
   };
 
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
     cmake
+    scdoc
     wrapGAppsHook3
   ];
 
@@ -36,7 +38,6 @@ stdenv.mkDerivation rec {
     gtk3
     gtk-layer-shell
     json_c
-    scdoc
     librsvg
   ];
 
@@ -44,6 +45,11 @@ stdenv.mkDerivation rec {
     "-Dlayershell=enabled"
   ];
 
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "dependency('scdoc'," "dependency('scdoc', native:true,"
+  '';
+
   # G_APPLICATION_FLAGS_NONE is deprecated in GLib 2.73.3+.
   env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
