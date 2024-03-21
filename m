From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.modernx: init at 0.2.8
Date: Thu, 21 Mar 2024 15:38:33 +0000
Message-ID: <297747.patch.32c042ce7287@nixpkgs.nixlore.dev>
In-Reply-To: <297747@nixpkgs.nixlore.dev>
References: <297747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297747/commits/32c042ce72873653f7d09211e5cbb17110af5f05
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../video/mpv/scripts/default.nix             |  1 +
 .../video/mpv/scripts/modernx.nix             | 35 +++++++++++++++++++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/modernx.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7a120a9c380..96e09869a6af 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11520,6 +11520,12 @@
       fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9";
     }];
   };
+  luftmensch-luftmensch = {
+    email = "valentinobocchetti59@gmail.com";
+    name = "Valentino Bocchetti";
+    github = "luftmensch-luftmensch";
+    githubId = 65391343;
+  };
   lugarun = {
     email = "lfschmidt.me@gmail.com";
     github = "lugarun";
diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index 68ccc3b139d1..6d36e0241d91 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -68,6 +68,7 @@ let
     convert = callPackage ./convert.nix { };
     cutter = callPackage ./cutter.nix { };
     inhibit-gnome = callPackage ./inhibit-gnome.nix { };
+    modernx = callPackage ./modernx.nix { };
     mpris = callPackage ./mpris.nix { };
     mpv-cheatsheet = callPackage ./mpv-cheatsheet.nix { };
     mpv-playlistmanager = callPackage ./mpv-playlistmanager.nix { };
diff --git a/pkgs/applications/video/mpv/scripts/modernx.nix b/pkgs/applications/video/mpv/scripts/modernx.nix
new file mode 100644
index 000000000000..2738a1f54d41
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/modernx.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeFontsConf,
+  buildLua,
+}:
+buildLua (finalAttrs: {
+  pname = "modernx";
+  version = "0.2.8";
+
+  src = fetchFromGitHub {
+    owner = "zydezu";
+    repo = "ModernX";
+    rev = finalAttrs.version;
+    sha256 = "sha256-rruscDutFyQCl5sTtQfmtYPcXKWU51/QFbghSOyMC9o=";
+  };
+
+  # the script uses custom "texture" fonts as the background for ui elements.
+  # In order for mpv to find them, we need to adjust the fontconfig search path.
+  postInstall = "cp -r *.ttf $out/share";
+  passthru.extraWrapperArgs = [
+    "--set"
+    "FONTCONFIG_FILE"
+    (toString (makeFontsConf {
+      fontDirectories = ["${finalAttrs.finalPackage}/share/fonts"];
+    }))
+  ];
+
+  meta = with lib; {
+    description = "Fork of modernX (a replacement for MPV that retains the functionality of the default OSC), adding additional features.";
+    homepage = "https://github.com/zydezu/ModernX";
+    license = licenses.unlicense;
+    maintainers = with lib.maintainers; [luftmensch-luftmensch];
+  };
+})
