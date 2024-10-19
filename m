From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tutanota-desktop: add update script
Date: Sat, 19 Oct 2024 13:28:24 +0000
Message-ID: <349778.patch.9ae63e93c26e@nixpkgs.nixlore.dev>
In-Reply-To: <349778@nixpkgs.nixlore.dev>
References: <349778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349778/commits/9ae63e93c26e7150a335e17f2d6d6c89cd2eec49
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/tutanota-desktop/default.nix    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
index e71abdbcd563..100864e5c821 100644
--- a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
+++ b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
@@ -1,6 +1,7 @@
 { lib
 , appimageTools
 , fetchurl
+, gitUpdater
 }:
 
 appimageTools.wrapType2 rec {
@@ -24,6 +25,12 @@ appimageTools.wrapType2 rec {
         --replace 'Exec=AppRun' 'Exec=${pname}'
     '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/tutao/tutanota";
+    rev-prefix = "tutanota-desktop-release-";
+    allowedVersions = ".+\\.[0-9]{6}\\..+";
+  };
+
   meta = with lib; {
     description = "Tuta official desktop client";
     homepage = "https://tuta.com/";
