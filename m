From: "Hannes" <33062605+HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rquickshare: init at 0.7.1
Date: Tue, 14 May 2024 08:10:52 +0000
Message-ID: <311593.patch.066472d28aec@nixpkgs.nixlore.dev>
In-Reply-To: <311593@nixpkgs.nixlore.dev>
References: <311593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311593/commits/066472d28aecf812e573fa5bfd8ae68657824cda
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rquickshare/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/rq/rquickshare/package.nix

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
new file mode 100644
index 000000000000..ea6df4c0c9d6
--- /dev/null
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -0,0 +1,49 @@
+{ stdenvNoCC, appimageTools, fetchurl, lib, makeDesktopItem, copyDesktopItems }:
+
+let
+  app = let
+    version = "0.7.1";
+  in
+    appimageTools.wrapType2 {
+      name = "rquickshare";
+      src = fetchurl {
+        url = "https://github.com/Martichou/rquickshare/releases/download/v${version}/r-quick-share_${version}_amd64.AppImage";
+        hash = "sha256-716d7T4nbs/dDS4KVGTADCpLO31U8iq6hDVD+c7Ks1I=";
+      };
+    };
+  icon = fetchurl {
+    url = "https://github.com/Martichou/rquickshare/blob/3ae1396f05cd9e97e3775adc46b9c2b204ff2104/snap/gui/r-quick-share.png";
+    hash = "sha256-fbx1oJIiTUDMzI3RdqvW+dH85fUjI1o94hor+yiDNW4=";
+  };
+in
+  stdenvNoCC.mkDerivation {
+    name = "rquickshare";
+    src = app;
+    nativeBuildInputs = [ copyDesktopItems ];
+    installPhase = ''
+      mkdir -p $out/bin
+      cp -r $src/bin/rquickshare $out/bin/rquickshare
+
+      runHook postInstall
+    '';
+    desktopItems = [
+      (makeDesktopItem {
+        name = "rQuickShare";
+        desktopName = "rQuickShare";
+        exec = "rquickshare";
+        icon = icon;
+        type = "Application";
+        terminal = false;
+        categories = [ "Development" ];
+      })
+    ];
+    meta = with lib; {
+      description = "A Quickshare client in Rust";
+      homepage = "https://github.com/Martichou/rquickshare";
+      changelog = "https://github.com/Martichou/rquickshare/blob/master/CHANGELOG.md";
+      license = licenses.gpl3Plus;
+      maintainers = with maintainers; [ hannesgith ];
+      mainProgram = "rquickshare";
+      platforms = [ "x86_64-linux" ];
+    };
+  }
