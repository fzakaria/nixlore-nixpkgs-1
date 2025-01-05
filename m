From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inochi-{session,creator}: use patchelf instead of LD_LIBRARY_PATH
Date: Sun, 05 Jan 2025 15:29:41 +0000
Message-ID: <371154.patch.21eac1d18a33@nixpkgs.nixlore.dev>
In-Reply-To: <371154@nixpkgs.nixlore.dev>
References: <371154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371154/commits/21eac1d18a334809437f533f198de21752cae729
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/inochi2d/generic.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
index 0a08ebbaae73..a8fe7f445892 100644
--- a/pkgs/applications/misc/inochi2d/generic.nix
+++ b/pkgs/applications/misc/inochi2d/generic.nix
@@ -128,13 +128,15 @@ buildDubPackage (
     postFixup = ''
       # Add support for `open file` dialog
       makeWrapper $out/share/${pname}/${pname} $out/bin/${pname} \
-          --prefix PATH : ${lib.makeBinPath [ zenity ]} \
-          --prefix LD_LIBRARY_PATH : ${
-            lib.makeLibraryPath [
-              libGL
-              luajit_2_1
-            ]
-          }
+        --prefix PATH : ${lib.makeBinPath [ zenity ]}
+
+      patchelf $out/share/${pname}/${pname} \
+        --add-rpath ${
+          lib.makeLibraryPath [
+            libGL
+            luajit_2_1
+          ]
+        }
     '';
 
     meta = {
