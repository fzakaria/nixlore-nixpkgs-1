From: "Eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skeditor: add desktopitem
Date: Fri, 01 Nov 2024 10:53:40 +0000
Message-ID: <352836.patch.311c6fa5c06d@nixpkgs.nixlore.dev>
In-Reply-To: <352836@nixpkgs.nixlore.dev>
References: <352836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352836/commits/311c6fa5c06d026e79d658487c5bcd99941f4fe2
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skeditor: fixed formatting

skeditor: fix icon
---
 pkgs/by-name/sk/skeditor/package.nix | 34 ++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
index 57ffd6d6b01e..1e71491844bc 100644
--- a/pkgs/by-name/sk/skeditor/package.nix
+++ b/pkgs/by-name/sk/skeditor/package.nix
@@ -3,6 +3,9 @@
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
+  makeDesktopItem,
+  copyDesktopItems,
+  iconConvTools,
 }:
 buildDotnetModule rec {
   pname = "skeditor";
@@ -22,6 +25,36 @@ buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
+  nativeBuildInputs = [
+    iconConvTools
+    copyDesktopItems
+  ];
+
+  postInstall = ''
+    icoFileToHiColorTheme SkEditor/Assets/SkEditor.ico skeditor $out
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "SkEditor";
+      exec = meta.main-program;
+      icon = "SkEditor";
+      startupWMClass = "SkEditor";
+      genericName = "Skript Editor";
+      keywords = [
+        "skeditor"
+        "SkEditor"
+      ];
+      categories = [
+        "Utility"
+        "TextEditor"
+        "Development"
+        "IDE"
+      ];
+    })
+  ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
@@ -29,6 +62,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/SkEditorTeam/SkEditor";
     changelog = "https://github.com/SkEditorTeam/SkEditor/releases/tag/v${version}";
     license = lib.licenses.mit;
+    main-program = "SkEditor";
     maintainers = with lib.maintainers; [ eveeifyeve ];
   };
 }
