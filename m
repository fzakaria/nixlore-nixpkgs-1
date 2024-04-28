From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] xlights: migrate to `by-name` overlay
Date: Sun, 28 Apr 2024 06:58:30 +0000
Message-ID: <307415.patch.dccff43736c8@nixpkgs.nixlore.dev>
In-Reply-To: <307415@nixpkgs.nixlore.dev>
References: <307415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307415/commits/dccff43736c8f3cf0bb114e68f1c2ff228581278
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xlights/default.nix | 20 --------------------
 pkgs/by-name/xl/xlights/package.nix        | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  3 ---
 3 files changed, 20 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/misc/xlights/default.nix
 create mode 100644 pkgs/by-name/xl/xlights/package.nix

diff --git a/pkgs/applications/misc/xlights/default.nix b/pkgs/applications/misc/xlights/default.nix
deleted file mode 100644
index 8e83f6441777..000000000000
--- a/pkgs/applications/misc/xlights/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ lib, appimageTools, fetchurl }:
-
-appimageTools.wrapType2 rec {
-  pname = "xlights";
-  version = "2024.09";
-
-  src = fetchurl {
-    url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
-    hash = "sha256-eXoSZUbwKu7174UVPguK9R0MgaMrV2jtRtLK/zSGvtw=";
-  };
-
-  meta = with lib; {
-    description = "xLights is a sequencer for Lights. xLights has usb and E1.31 drivers. You can create sequences in this object oriented program. You can create playlists, schedule them, test your hardware, convert between different sequencers.";
-    homepage = "https://xlights.org";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ kashw2 ];
-    platforms = platforms.linux;
-    mainProgram = "xlights-${version}";
-  };
-}
diff --git a/pkgs/by-name/xl/xlights/package.nix b/pkgs/by-name/xl/xlights/package.nix
new file mode 100644
index 000000000000..8e83f6441777
--- /dev/null
+++ b/pkgs/by-name/xl/xlights/package.nix
@@ -0,0 +1,20 @@
+{ lib, appimageTools, fetchurl }:
+
+appimageTools.wrapType2 rec {
+  pname = "xlights";
+  version = "2024.09";
+
+  src = fetchurl {
+    url = "https://github.com/smeighan/xLights/releases/download/${version}/xLights-${version}-x86_64.AppImage";
+    hash = "sha256-eXoSZUbwKu7174UVPguK9R0MgaMrV2jtRtLK/zSGvtw=";
+  };
+
+  meta = with lib; {
+    description = "xLights is a sequencer for Lights. xLights has usb and E1.31 drivers. You can create sequences in this object oriented program. You can create playlists, schedule them, test your hardware, convert between different sequencers.";
+    homepage = "https://xlights.org";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ kashw2 ];
+    platforms = platforms.linux;
+    mainProgram = "xlights-${version}";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 563c6d99951e..6d9757bc8ee1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14408,11 +14408,8 @@ with pkgs;
 
   xl2tpd = callPackage ../tools/networking/xl2tpd { };
 
-  xlights = callPackage ../applications/misc/xlights/default.nix { };
-
   xe = callPackage ../tools/system/xe { };
 
-
   xray = callPackage ../tools/networking/xray { };
 
   xteve = callPackage ../servers/xteve { };
