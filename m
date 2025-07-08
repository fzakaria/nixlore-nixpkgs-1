From: "qxrein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Shiru: init application
Date: Tue, 08 Jul 2025 15:21:51 +0000
Message-ID: <423509.patch.7e31d5527c0f@nixpkgs.nixlore.dev>
In-Reply-To: <423509@nixpkgs.nixlore.dev>
References: <423509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423509/commits/7e31d5527c0f693c1524eb57ef627cc6bc08f658
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/shiru/default.nix | 62 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/video/shiru/default.nix

diff --git a/pkgs/applications/video/shiru/default.nix b/pkgs/applications/video/shiru/default.nix
new file mode 100644
index 000000000000..ba988be719a5
--- /dev/null
+++ b/pkgs/applications/video/shiru/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, fetchurl
+, appimageTools
+, nix-update-script
+}:
+
+let
+  pname = "shiru";
+  tag = "6.1.4";
+  
+  src = fetchurl {
+    url = "https://github.com/RockinChaos/Shiru/releases/download/v${tag}/linux-Shiru-v${tag}.AppImage";
+    hash = "sha256-lgJd5RDZGXys+DPf7mWJ2L7/Ei14/xwVjZYTKOod52A=";
+  };
+  
+  appimageContents = appimageTools.extractType2 { inherit pname tag src; };
+  
+in appimageTools.wrapType2 {
+  inherit pname tag src;
+  
+  extraInstallCommands = ''
+    # Copy desktop entry
+    mkdir -p $out/share/applications
+    cp ${appimageContents}/shiru.desktop $out/share/applications/
+    
+    # Copy icon
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp ${appimageContents}/shiru.png $out/share/icons/hicolor/512x512/apps/
+    
+    # Fix desktop entry
+    substituteInPlace $out/share/applications/shiru.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+  
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+  
+  meta = {
+    description = "BitTorrent streaming software with no paws in the way—watch anime in real-time, no waiting for downloads";
+    longDescription = ''
+      Shiru is a fork of Miru v5.5.10 that enhances the anime streaming experience 
+      with a feature-rich environment and full mobile support. It blends the power 
+      of BitTorrent streaming with the convenience of traditional streaming platforms.
+      
+      Features include:
+      - Anime integration with AniList & MyAnimeList
+      - Full subtitle support with softcoded and external files
+      - Seamless video controls and keyboard shortcuts
+      - Torrent streaming in real-time
+      - Discord Rich Presence integration
+      - Picture-in-Picture mode
+    '';
+    homepage = "https://github.com/RockinChaos/Shiru";
+    changelog = "https://github.com/RockinChaos/Shiru/releases/tag/v${tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.qxrein ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "shiru";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36d708c3be27..739a14199b23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4323,6 +4323,8 @@ with pkgs;
 
   shellify = haskellPackages.shellify.bin;
 
+  shiru = callPackage ../applications/video/shiru { };
+
   shiv = with python3Packages; toPythonApplication shiv;
 
   slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
