From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poedit: move to pkgs/by-name
Date: Sat, 25 Jan 2025 19:38:37 +0000
Message-ID: <376787.patch.bfc192c114e3@nixpkgs.nixlore.dev>
In-Reply-To: <376787@nixpkgs.nixlore.dev>
References: <376787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376787/commits/bfc192c114e38051fc20a5563f677438287a1919
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poedit/package.nix | 90 ++++++++++++++++++++++++++++++
 pkgs/tools/text/poedit/default.nix | 90 ------------------------------
 pkgs/top-level/all-packages.nix    |  4 --
 3 files changed, 90 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/po/poedit/package.nix
 delete mode 100644 pkgs/tools/text/poedit/default.nix

diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
new file mode 100644
index 000000000000..8b702994a000
--- /dev/null
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  libtool,
+  gettext,
+  pkg-config,
+  wxGTK32,
+  boost,
+  icu,
+  lucenepp,
+  asciidoc,
+  libxslt,
+  xmlto,
+  gtk3,
+  gtkspell3,
+  pugixml,
+  nlohmann_json,
+  hicolor-icon-theme,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "poedit";
+  version = "3.4.4";
+
+  src = fetchFromGitHub {
+    owner = "vslavik";
+    repo = "poedit";
+    rev = "v${version}-oss";
+    hash = "sha256-SZjsJQYJCXQendzQ2Tobg+IgkWL6lFX5YnMfruPt7UA=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    asciidoc
+    wrapGAppsHook3
+    libxslt
+    xmlto
+    boost
+    libtool
+    pkg-config
+  ];
+
+  buildInputs = [
+    lucenepp
+    nlohmann_json
+    wxGTK32
+    icu
+    pugixml
+    gtk3
+    gtkspell3
+    hicolor-icon-theme
+  ];
+
+  propagatedBuildInputs = [ gettext ];
+
+  preConfigure = "
+    patchShebangs bootstrap
+    ./bootstrap
+  ";
+
+  configureFlags = [
+    "--without-cld2"
+    "--without-cpprest"
+    "--with-boost-libdir=${boost.out}/lib"
+    "CPPFLAGS=-I${nlohmann_json}/include/nlohmann/"
+    "LDFLAGS=-llucene++"
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ gettext ]}")
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Cross-platform gettext catalogs (.po files) editor";
+    mainProgram = "poedit";
+    homepage = "https://www.poedit.net/";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dasj19 ];
+    # configure: error: GTK+ build of wxWidgets is required
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/tools/text/poedit/default.nix b/pkgs/tools/text/poedit/default.nix
deleted file mode 100644
index 8b702994a000..000000000000
--- a/pkgs/tools/text/poedit/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-  gettext,
-  pkg-config,
-  wxGTK32,
-  boost,
-  icu,
-  lucenepp,
-  asciidoc,
-  libxslt,
-  xmlto,
-  gtk3,
-  gtkspell3,
-  pugixml,
-  nlohmann_json,
-  hicolor-icon-theme,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "poedit";
-  version = "3.4.4";
-
-  src = fetchFromGitHub {
-    owner = "vslavik";
-    repo = "poedit";
-    rev = "v${version}-oss";
-    hash = "sha256-SZjsJQYJCXQendzQ2Tobg+IgkWL6lFX5YnMfruPt7UA=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    asciidoc
-    wrapGAppsHook3
-    libxslt
-    xmlto
-    boost
-    libtool
-    pkg-config
-  ];
-
-  buildInputs = [
-    lucenepp
-    nlohmann_json
-    wxGTK32
-    icu
-    pugixml
-    gtk3
-    gtkspell3
-    hicolor-icon-theme
-  ];
-
-  propagatedBuildInputs = [ gettext ];
-
-  preConfigure = "
-    patchShebangs bootstrap
-    ./bootstrap
-  ";
-
-  configureFlags = [
-    "--without-cld2"
-    "--without-cpprest"
-    "--with-boost-libdir=${boost.out}/lib"
-    "CPPFLAGS=-I${nlohmann_json}/include/nlohmann/"
-    "LDFLAGS=-llucene++"
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ gettext ]}")
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Cross-platform gettext catalogs (.po files) editor";
-    mainProgram = "poedit";
-    homepage = "https://www.poedit.net/";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dasj19 ];
-    # configure: error: GTK+ build of wxWidgets is required
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cb482bc375f..a68a8c91a510 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4752,10 +4752,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  poedit = callPackage ../tools/text/poedit {
-    wxGTK32 = wxGTK32.override { withWebKit = true; };
-  };
-
   polaris = callPackage ../servers/polaris { };
 
   polaris-web = callPackage ../servers/polaris/web.nix { };
