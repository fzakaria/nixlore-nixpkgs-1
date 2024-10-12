From: "Dany Sluijk" <me@dany.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bambu-studio: format file
Date: Sat, 12 Oct 2024 13:27:03 +0000
Message-ID: <348091.patch.b7f7cc1dce81@nixpkgs.nixlore.dev>
In-Reply-To: <348091@nixpkgs.nixlore.dev>
References: <348091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348091/commits/b7f7cc1dce81a15f12808245a69851aec818e69b
X-GitHub-Login: dsluijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bambu-studio/default.nix             | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/bambu-studio/default.nix b/pkgs/applications/misc/bambu-studio/default.nix
index e753828b78dd..47bcc82a20cf 100644
--- a/pkgs/applications/misc/bambu-studio/default.nix
+++ b/pkgs/applications/misc/bambu-studio/default.nix
@@ -43,17 +43,18 @@
   withSystemd ? stdenv.hostPlatform.isLinux,
 }:
 let
-  wxGTK' = (wxGTK31.override {
+  wxGTK' =
+    (wxGTK31.override {
       withCurl = true;
       withPrivateFonts = true;
       withWebKit = true;
-    })
-    .overrideAttrs (old: {
-      configureFlags = old.configureFlags ++ [
-        # Disable noisy debug dialogs
-        "--enable-debug=no"
-      ];
-    });
+    }).overrideAttrs
+      (old: {
+        configureFlags = old.configureFlags ++ [
+          # Disable noisy debug dialogs
+          "--enable-debug=no"
+        ];
+      });
 
   openvdb' = openvdb.overrideAttrs (old: {
     buildInputs = [
@@ -192,7 +193,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/bambulab/BambuStudio";
     changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${version}";
     license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ zhaofengli dsluijk ];
+    maintainers = with maintainers; [
+      zhaofengli
+      dsluijk
+    ];
     mainProgram = "bambu-studio";
     platforms = platforms.linux;
   };
