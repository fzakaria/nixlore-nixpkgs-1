From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archi: bugfix - added missing glib
Date: Fri, 20 Sep 2024 16:39:04 +0000
Message-ID: <343300.patch.98297f0bf45c@nixpkgs.nixlore.dev>
In-Reply-To: <343300@nixpkgs.nixlore.dev>
References: <343300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343300/commits/98297f0bf45c6cbbe622bca819d3639935d76dba
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #343272
---
 pkgs/tools/misc/archi/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index 9f3edad29a3b..b5328e7fab28 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , jdk
 , libsecret
+, glib
 , webkitgtk_4_0
 , wrapGAppsHook3
 , _7zz
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
 
         install -D -m755 Archi $out/libexec/Archi
         makeWrapper $out/libexec/Archi $out/bin/Archi \
-          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ webkitgtk_4_0 ])} \
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ glib webkitgtk_4_0 ])} \
           --set WEBKIT_DISABLE_DMABUF_RENDERER 1 \
           --prefix PATH : ${jdk}/bin
       ''
