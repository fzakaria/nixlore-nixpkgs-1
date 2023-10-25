From: "Rebecca Kelly" <bk@ancilla.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] crossfire-jxclient: init at 2025-01
Date: Wed, 25 Oct 2023 01:30:44 +0000
Message-ID: <263261.patch.6a0a6662961c@nixpkgs.nixlore.dev>
In-Reply-To: <263261@nixpkgs.nixlore.dev>
References: <263261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263261/commits/6a0a6662961c759f37b879458d50236e8e044f6c
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an alternate, fullscreen, Java-based client for Crossfire, usable on the
same servers as the "main" GTK client.

As with many things Crossfire, it hasn't had an official release in a long time
but is still under active development, so I identify it by date of commit.
---
 .../by-name/cr/crossfire-jxclient/package.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/cr/crossfire-jxclient/package.nix

diff --git a/pkgs/by-name/cr/crossfire-jxclient/package.nix b/pkgs/by-name/cr/crossfire-jxclient/package.nix
new file mode 100644
index 000000000000..dbceaf66fdfc
--- /dev/null
+++ b/pkgs/by-name/cr/crossfire-jxclient/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  makeWrapper,
+  gradle,
+  jre,
+  ffmpeg
+}:
+
+stdenv.mkDerivation rec {
+  name = "crossfire-jxclient";
+  version = "2025-01";
+
+  src = builtins.fetchGit {
+    url = "https://git.code.sf.net/p/crossfire/jxclient";
+    ref = "master";
+    rev = "01471f0fdf7a5fd8b4ea6d5b49bde7edead5c505";
+    submodules = true;
+    shallow = true;
+  };
+
+  nativeBuildInputs = [ jre gradle makeWrapper ffmpeg ];
+
+  buildPhase = ''
+    gradle :createJar
+  '';
+
+  installPhase = ''
+    mkdir -pv $out/share/java $out/bin
+    cp jxclient.jar $out/share/java/jxclient.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/crossfire-jxclient \
+      --add-flags "-jar $out/share/java/jxclient.jar" \
+      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=on' \
+      --set _JAVA_AWT_WM_NONREPARENTING 1
+  '';
+
+  meta = with lib; {
+    description = "Java-based fullscreen client for the Crossfire free MMORPG";
+    homepage = "http://crossfire.real-time.com/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54597ef53db8..7ed5c45486bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17240,6 +17240,7 @@ with pkgs;
 
   crossfire-arch = callPackage ../by-name/cr/crossfire-arch/package.nix { };
   crossfire-client = callPackage ../by-name/cr/crossfire-client/package.nix { };
+  crossfire-jxclient = callPackage ../by-name/cr/crossfire-jxclient/package.nix { };
   crossfire-maps = callPackage ../by-name/cr/crossfire-maps/package.nix { };
   crossfire-server = callPackage ../by-name/cr/crossfire-server/package.nix { };
 
