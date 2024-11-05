From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lunatask: move to pkgs/by-name
Date: Tue, 05 Nov 2024 10:41:25 +0000
Message-ID: <353792.patch.9de71c61f5e8@nixpkgs.nixlore.dev>
In-Reply-To: <353792@nixpkgs.nixlore.dev>
References: <353792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353792/commits/9de71c61f5e87e35c0017a0dcc90a47977ecf452
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lunatask/default.nix | 47 ---------------------
 pkgs/applications/misc/lunatask/update.py   | 18 --------
 pkgs/by-name/lu/lunatask/package.nix        | 47 +++++++++++++++++++++
 pkgs/by-name/lu/lunatask/update.py          | 18 ++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 65 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/misc/lunatask/default.nix
 delete mode 100755 pkgs/applications/misc/lunatask/update.py
 create mode 100644 pkgs/by-name/lu/lunatask/package.nix
 create mode 100755 pkgs/by-name/lu/lunatask/update.py

diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
deleted file mode 100644
index 712105afc579..000000000000
--- a/pkgs/applications/misc/lunatask/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-}:
-
-let
-  version = "2.0.11";
-  pname = "lunatask";
-
-  src = fetchurl {
-    url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
-    sha256 = "sha256-aGU8WsC3jLg8xOF7HzW6oGxizBa3afiT+qS1oyi1r7o=";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  passthru.updateScript = ./update.py;
-
-  meta = with lib; {
-    description = "All-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
-    longDescription = ''
-      Lunatask is an all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app. It remembers stuff for you and keeps track of your mental health.
-    '';
-    homepage = "https://lunatask.app";
-    downloadPage = "https://lunatask.app/download";
-    changelog = "https://lunatask.app/releases/${version}";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ henkery ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "lunatask";
-  };
-}
diff --git a/pkgs/applications/misc/lunatask/update.py b/pkgs/applications/misc/lunatask/update.py
deleted file mode 100755
index 128b7e78fbaf..000000000000
--- a/pkgs/applications/misc/lunatask/update.py
+++ /dev/null
@@ -1,18 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python --packages python3 python3Packages.feedparser common-updater-scripts
-"""
-Parses the latest version from atom feed and runs update-source-version
-"""
-
-import subprocess
-import feedparser
-
-URL = "https://lunatask.app/releases/atom.xml"
-
-feed = feedparser.parse(URL)
-
-latest_entry = feed.entries[0]
-
-latest_version = latest_entry.title.split()[-1].lstrip("v")
-
-subprocess.run(["update-source-version", "lunatask", latest_version], check=True)
diff --git a/pkgs/by-name/lu/lunatask/package.nix b/pkgs/by-name/lu/lunatask/package.nix
new file mode 100644
index 000000000000..712105afc579
--- /dev/null
+++ b/pkgs/by-name/lu/lunatask/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  version = "2.0.11";
+  pname = "lunatask";
+
+  src = fetchurl {
+    url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
+    sha256 = "sha256-aGU8WsC3jLg8xOF7HzW6oGxizBa3afiT+qS1oyi1r7o=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/${pname}.png $out/share/icons/hicolor/512x512/apps/${pname}.png
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = with lib; {
+    description = "All-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app";
+    longDescription = ''
+      Lunatask is an all-in-one encrypted todo list, notebook, habit and mood tracker, pomodoro timer, and journaling app. It remembers stuff for you and keeps track of your mental health.
+    '';
+    homepage = "https://lunatask.app";
+    downloadPage = "https://lunatask.app/download";
+    changelog = "https://lunatask.app/releases/${version}";
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ henkery ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "lunatask";
+  };
+}
diff --git a/pkgs/by-name/lu/lunatask/update.py b/pkgs/by-name/lu/lunatask/update.py
new file mode 100755
index 000000000000..128b7e78fbaf
--- /dev/null
+++ b/pkgs/by-name/lu/lunatask/update.py
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python --packages python3 python3Packages.feedparser common-updater-scripts
+"""
+Parses the latest version from atom feed and runs update-source-version
+"""
+
+import subprocess
+import feedparser
+
+URL = "https://lunatask.app/releases/atom.xml"
+
+feed = feedparser.parse(URL)
+
+latest_entry = feed.entries[0]
+
+latest_version = latest_entry.title.split()[-1].lstrip("v")
+
+subprocess.run(["update-source-version", "lunatask", latest_version], check=True)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55968eed1355..237746d16f25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9113,8 +9113,6 @@ with pkgs;
 
   ltwheelconf = callPackage ../applications/misc/ltwheelconf { };
 
-  lunatask = callPackage ../applications/misc/lunatask { };
-
   lvmsync = callPackage ../tools/backup/lvmsync { };
 
   kapp = callPackage ../tools/networking/kapp { };
