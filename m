From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/73] joplin-desktop: add multiarch update script
Date: Fri, 25 Apr 2025 18:55:03 +0000
Message-ID: <401842.patch.942a3ba0c66b@nixpkgs.nixlore.dev>
In-Reply-To: <401842@nixpkgs.nixlore.dev>
References: <401842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401842/commits/942a3ba0c66b2c0344e143094481c34df34be5f2
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix    | 26 ++++-----------
 .../jo/joplin-desktop/release-data.json       | 15 +++++++++
 pkgs/by-name/jo/joplin-desktop/update.py      | 32 +++++++++++++++++++
 3 files changed, 54 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/jo/joplin-desktop/release-data.json
 create mode 100755 pkgs/by-name/jo/joplin-desktop/update.py

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 4eeb4fb028be..dc953f8dc1fa 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -9,29 +9,13 @@
 
 let
   pname = "joplin-desktop";
-  version = "3.1.24";
+  inherit (releaseData) version;
 
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
 
-  suffix =
-    {
-      x86_64-linux = ".AppImage";
-      x86_64-darwin = ".dmg";
-      aarch64-darwin = "-arm64.dmg";
-    }
-    .${system} or throwSystem;
-
-  src = fetchurl {
-    url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}${suffix}";
-    sha256 =
-      {
-        x86_64-linux = "sha256-ImFB4KwJ/vAHtZUbLAdnIRpd+o2ZaXKy9luw/jnPLSE=";
-        x86_64-darwin = "sha256-Of6VXX40tCis+ou26LtJKOZm/87P3rsTHtnvSDwF8VY=";
-        aarch64-darwin = "sha256-HtHuZQhIkiI8GrhB9nCOTAN1hOs+9POJFRIsRUNikYs=";
-      }
-      .${system} or throwSystem;
-  };
+  releaseData = lib.importJSON ./release-data.json;
+  src = fetchurl releaseData.${system} or throwSystem;
 
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
@@ -82,6 +66,8 @@ let
       substituteInPlace $out/share/applications/joplin.desktop \
         --replace-fail 'Exec=AppRun' 'Exec=joplin-desktop'
     '';
+
+    passthru.updateScript = ./update.py;
   };
 
   darwin = stdenv.mkDerivation {
@@ -108,6 +94,8 @@ let
       cp -R Joplin.app $out/Applications
       runHook postInstall
     '';
+
+    passthru.updateScript = ./update.py;
   };
 in
 if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/jo/joplin-desktop/release-data.json b/pkgs/by-name/jo/joplin-desktop/release-data.json
new file mode 100644
index 000000000000..0416b67a8273
--- /dev/null
+++ b/pkgs/by-name/jo/joplin-desktop/release-data.json
@@ -0,0 +1,15 @@
+{
+  "version": "3.1.24",
+  "x86_64-linux": {
+    "url": "https://github.com/laurent22/joplin/releases/download/v3.1.24/Joplin-3.1.24.AppImage",
+    "sha256": "089drwwzxc2vysr74scripx5s6i1cw3jq6wmnl3z1zh9mkh42q92"
+  },
+  "x86_64-darwin": {
+    "url": "https://github.com/laurent22/joplin/releases/download/v3.1.24/Joplin-3.1.24.dmg",
+    "sha256": "0mpi0ly4ivyr3q9vppngrvzndri896xyidlbzan2id1lgrfrbzir"
+  },
+  "aarch64-darwin": {
+    "url": "https://github.com/laurent22/joplin/releases/download/v3.1.24/Joplin-3.1.24-arm64.dmg",
+    "sha256": "12wic91lab0j2n4z7x1yxf27a0scirqgchdq38y254j811jyxl8y"
+  }
+}
\ No newline at end of file
diff --git a/pkgs/by-name/jo/joplin-desktop/update.py b/pkgs/by-name/jo/joplin-desktop/update.py
new file mode 100755
index 000000000000..f96e26a59102
--- /dev/null
+++ b/pkgs/by-name/jo/joplin-desktop/update.py
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p 'python3.withPackages(ps: [ps.requests ps.plumbum])' nix-prefetch
+import json
+import requests
+
+from pathlib import Path
+
+from plumbum.cmd import nix_prefetch_url
+
+HERE = Path(__file__).parent
+SUFFIXES = (
+    ("x86_64-linux", ".AppImage"),
+    ("x86_64-darwin", ".dmg"),
+    ("aarch64-darwin", "-arm64.dmg"),
+)
+
+latest = requests.get(
+    "https://api.github.com/repos/laurent22/joplin/releases/latest"
+).json()
+tag = latest["tag_name"]
+version = tag[1:]
+release = {
+    "version": version,
+}
+
+for arch, suffix in SUFFIXES:
+    url = f"https://github.com/laurent22/joplin/releases/download/v{version}/Joplin-{version}{suffix}"
+    release[arch] = {"url": url, "sha256": nix_prefetch_url(url).strip()}
+
+with HERE.joinpath("release-data.json").open("w") as fd:
+    json.dump(release, fd, indent=2)
+    fd.write("\n")
