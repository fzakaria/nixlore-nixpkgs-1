From: "Lucien Zimmermann" <lucien.zimmermann@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sweethome3d: fix list of platforms and darwin build
Date: Thu, 28 Nov 2024 12:32:33 +0000
Message-ID: <359837.patch.ea674d1f23bf@nixpkgs.nixlore.dev>
In-Reply-To: <359837@nixpkgs.nixlore.dev>
References: <359837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359837/commits/ea674d1f23bfe6b10d7320fc7fd4e1e3340cbd91
X-GitHub-Login: lpzimmermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/sweethome3d/default.nix | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
index 0016e7ab4fec..c60ad9d69bf6 100644
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -40,18 +40,17 @@ let
       genericName = "Computer Aided (Interior) Design";
       categories = [ "Graphics" "2DGraphics" "3DGraphics" ];
     };
-
-    postPatch = ''
+    postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
       addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
       autoPatchelf lib
-
+    '' + ''
       # Nix cannot see the runtime references to the paths we just patched in
       # once they've been compressed into the .jar. Scan for and remember them
       # as plain text so they don't get overlooked.
-      find . -name '*.so' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
+      find . -name '*.so' -or -name '*.dylib' | xargs strings | { grep '/nix/store' || :; } >> ./.jar-paths
     '';
 
-    nativeBuildInputs = [ makeWrapper autoPatchelfHook stripJavaArchivesHook ];
+    nativeBuildInputs = [ makeWrapper stripJavaArchivesHook ] ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
     buildInputs = [ ant jdk p7zip gtk3 gsettings-desktop-schemas libXxf86vm ];
 
     # upstream targets Java 7 by default
@@ -99,8 +98,16 @@ let
       homepage = "http://www.sweethome3d.com/index.jsp";
       inherit description;
       inherit license;
-      maintainers = [ lib.maintainers.edwtjo ];
-      platforms = lib.platforms.linux;
+      maintainers = with lib.maintainers; [
+        edwtjo
+        lpzimmermann
+      ];
+      platforms = [
+        "i686-linux"
+        "x86_64-darwin"
+        "x86_64-linux"
+        "aarch64-darwin"
+      ];
       mainProgram = exec;
     };
   };
