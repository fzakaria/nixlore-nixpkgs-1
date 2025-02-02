From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clementine: 1.4.rc2-unstable-2024-05-12 -> 1.4.1
Date: Sun, 02 Feb 2025 15:10:34 +0000
Message-ID: <378848.patch.f524f3b3ecd4@nixpkgs.nixlore.dev>
In-Reply-To: <378848@nixpkgs.nixlore.dev>
References: <378848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378848/commits/f524f3b3ecd443fb7391285d28f6da34da4b9366
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/clementine/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
index 886d52a948eb..f175071aa40d 100644
--- a/pkgs/applications/audio/clementine/default.nix
+++ b/pkgs/applications/audio/clementine/default.nix
@@ -30,7 +30,7 @@
   pkg-config,
   sparsehash,
   config,
-  makeWrapper,
+  wrapQtAppsHook,
   gst_plugins,
   util-linux,
   libunwind,
@@ -49,19 +49,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clementine";
-  version = "1.4.rc2-unstable-2024-05-12";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
-    rev = "7607ddcb96e79d373c4b60d9de21f3315719c7d8";
-    hash = "sha256-yOG/Je6N8YEsu5AOtxOFgDl3iqb97assYMZYMSwQqqk=";
+    tag = finalAttrs.version;
+    hash = "sha256-ges7PHsv/J0R5dqmKvS5BpYxOgy9YB8hZMXOIe16M6A=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    makeWrapper
+    wrapQtAppsHook
     util-linux
     libunwind
     libselinux
@@ -125,8 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSPOTIFY_BLOB=OFF"
   ];
 
+  dontWrapQtApps = true;
+
   postInstall = ''
-    wrapProgram $out/bin/clementine \
+    wrapQtApp $out/bin/clementine \
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
   '';
 
