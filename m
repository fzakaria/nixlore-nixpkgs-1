From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gnome-feeds: 0.16.2 -> 2.2.0
Date: Tue, 18 Jun 2024 14:48:35 +0000
Message-ID: <320801.patch.6c895ffbe9eb@nixpkgs.nixlore.dev>
In-Reply-To: <320801@nixpkgs.nixlore.dev>
References: <320801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320801/commits/6c895ffbe9eb840f6e006ac7b34bce82598242fb
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-feeds/listparser.nix | 32 -----------
 pkgs/by-name/gn/gnome-feeds/package.nix    | 64 ++++++++++++----------
 2 files changed, 34 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnome-feeds/listparser.nix

diff --git a/pkgs/by-name/gn/gnome-feeds/listparser.nix b/pkgs/by-name/gn/gnome-feeds/listparser.nix
deleted file mode 100644
index 09e41d63e4c0..000000000000
--- a/pkgs/by-name/gn/gnome-feeds/listparser.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-}:
-
-python3.pkgs.buildPythonPackage rec {
-  pname = "listparser";
-  version = "0.18";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0hdqs1mmayw1r8yla43hgb4d9y3zqs5483vgf8j9ygczkd2wrq2b";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    requests
-    six
-  ];
-
-  checkPhase = ''
-    ${python3.interpreter} lptest.py
-  '';
-
-  meta = with lib; {
-    description = "Parser for subscription lists";
-    homepage = "https://github.com/kurtmckee/listparser";
-    license = licenses.lgpl3Plus;
-    maintainers = [ maintainers.pbogdan ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gn/gnome-feeds/package.nix b/pkgs/by-name/gn/gnome-feeds/package.nix
index 51200b7c0915..0eb92170255d 100644
--- a/pkgs/by-name/gn/gnome-feeds/package.nix
+++ b/pkgs/by-name/gn/gnome-feeds/package.nix
@@ -1,64 +1,72 @@
 {
   lib,
-  callPackage,
+  python3,
 
   fetchFromGitLab,
+  fetchpatch,
 
   appstream,
   gobject-introspection,
   meson,
   ninja,
   pkg-config,
-  wrapGAppsHook3,
+  blueprint-compiler,
+  wrapGAppsHook4,
 
-  glib,
   glib-networking,
-  gtk3,
-  libhandy,
-  listparser ? callPackage ./listparser.nix { },
-  webkitgtk,
-  python3,
+  libadwaita,
+  webkitgtk_6_0,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gnome-feeds";
-  version = "0.16.2";
+  version = "2.2.0";
+  pyproject = false;
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "gfeeds";
     rev = version;
-    sha256 = "sha256-66dwVR9owg050aHCHJek7jYnT+/yyCKo4AaUE0hCqBA=";
+    hash = "sha256-XKwRFjz4ocH01mj8KshLGmGxbm/uvDiyYRf65KL0UFw=";
   };
 
-  format = "other";
+  patches = [
+    # both patches needed to built with newer blueprint-compiler
+    (fetchpatch {
+      name = "fix-for-blueprint-0.8.patch";
+      url = "https://gitlab.gnome.org/World/gfeeds/-/commit/cfe860f44f685be302e2ad9f30b55bab08e078ce.patch";
+      hash = "sha256-exkq9KykB60/X8u3+T1/sShrhGP8BvNkaBWPzm2mchc=";
+    })
+    (fetchpatch {
+      name = "upgrade-blueprint-0.8-syntax.patch";
+      url = "https://gitlab.gnome.org/World/gfeeds/-/commit/d099fda0c62e338080061683a154f711cc487b30.patch";
+      hash = "sha256-M6QLRTj+CItk3XPDeexf3/+B1YHJoHsTjwdE6iw1xjM=";
+    })
+  ];
 
   nativeBuildInputs = [
     appstream
-    glib # for glib-compile-schemas
     gobject-introspection
     meson
     ninja
     pkg-config
-    wrapGAppsHook3
+    blueprint-compiler
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    glib
     glib-networking
-    gtk3
-    libhandy
-    webkitgtk
+    libadwaita
+    webkitgtk_6_0
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     beautifulsoup4
+    humanize
     python-dateutil
-    feedparser
-    html5lib
-    listparser
-    lxml
+    syndication-domination
+    python-magic
     pillow
     pygments
     pygobject3
@@ -73,16 +81,12 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  passthru = {
-    inherit listparser;
-  };
-
-  meta = with lib; {
+  meta = {
     description = "RSS/Atom feed reader for GNOME";
     mainProgram = "gfeeds";
     homepage = "https://gitlab.gnome.org/World/gfeeds";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.pbogdan ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.pbogdan ];
+    platforms = lib.platforms.linux;
   };
 }
