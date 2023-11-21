From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gb-studio: init at 3.1.0
Date: Tue, 21 Nov 2023 13:19:51 +0000
Message-ID: <268959.patch.b5aefaee8bb6@nixpkgs.nixlore.dev>
In-Reply-To: <268959@nixpkgs.nixlore.dev>
References: <268959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268959/commits/b5aefaee8bb61f110b3aea2b34a3f19181db93b1
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes: #185564
---
 pkgs/development/tools/gb-studio/default.nix | 48 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/tools/gb-studio/default.nix

diff --git a/pkgs/development/tools/gb-studio/default.nix b/pkgs/development/tools/gb-studio/default.nix
new file mode 100644
index 000000000000..436128954a53
--- /dev/null
+++ b/pkgs/development/tools/gb-studio/default.nix
@@ -0,0 +1,48 @@
+{ lib, appimageTools, fetchurl, makeDesktopItem }:
+
+appimageTools.wrapType2 rec {
+  pname = "gb-studio";
+  version = "3.1.0";
+
+  src = fetchurl {
+    url =
+      "https://github.com/chrismaltby/${pname}/releases/download/v${version}/${pname}-linux.AppImage";
+    hash = "sha256-vHk7rDbQsU+qPSdhH/34OTvS4jG5ybyPEr9ZTl4ZUxs=";
+  };
+
+  runScript = "appimage-exec.sh -w ${
+      appimageTools.extractType2 { inherit pname version src; }
+    } -- --disable-seccomp-filter-sandbox";
+
+  extraInstallCommands = let
+    desktopItem = makeDesktopItem {
+      name = pname;
+      desktopName = "GB Studio";
+      comment = "Visual retro game maker";
+      genericName = "GB Studio";
+      exec = "${meta.mainProgram} %U";
+      icon = pname;
+      type = "Application";
+      startupNotify = true;
+      categories = [ "GNOME" "GTK" "Utility" ];
+    };
+    # bash
+  in ''
+    mv "$out/bin/${pname}-${version}" "$out/bin/${pname}"
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
+  '';
+
+  meta = with lib; {
+    description =
+      "A quick and easy to use drag and drop retro game creator for your favourite handheld video game system";
+    homepage = "https://www.gbstudio.dev/";
+    changelog =
+      "https://github.com/chrismaltby/${pname}/releases/tag/v${version}";
+    mainProgram = pname;
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    maintainers = with maintainers; [ musjj ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a4e6728c301..a9f609b857d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3846,6 +3846,8 @@ with pkgs;
 
   gams = callPackage ../tools/misc/gams (config.gams or {});
 
+  gb-studio = callPackage ../development/tools/gb-studio { };
+
   gem = callPackage ../applications/audio/pd-plugins/gem { };
 
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
