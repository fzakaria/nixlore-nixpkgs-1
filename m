From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unison: 2.53.2 -> 2.53.4
Date: Tue, 20 Feb 2024 00:43:38 +0000
Message-ID: <290078.patch.f844dad6ee0a@nixpkgs.nixlore.dev>
In-Reply-To: <290078@nixpkgs.nixlore.dev>
References: <290078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290078/commits/f844dad6ee0a58a7aebf16fd7c02c1bb93b3f6b2
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/unison/default.nix        | 76 -------------------
 pkgs/by-name/un/unison/package.nix            | 64 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 --
 3 files changed, 64 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/unison/default.nix
 create mode 100644 pkgs/by-name/un/unison/package.nix

diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
deleted file mode 100644
index 5245030fd7f3..000000000000
--- a/pkgs/applications/networking/sync/unison/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, ocamlPackages
-, ncurses
-, copyDesktopItems
-, makeDesktopItem
-, wrapGAppsHook
-, gsettings-desktop-schemas
-, zlib
-, enableX11 ? true
-, Cocoa
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "unison";
-  version = "2.53.2";
-
-  src = fetchFromGitHub {
-    owner = "bcpierce00";
-    repo = "unison";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-H+70NZZP0cUsxetFcsjWEx2kENsgMdo/41wBwwaX6zg=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ ocamlPackages.ocaml ]
-    ++ lib.optionals enableX11 [ copyDesktopItems wrapGAppsHook ];
-  buildInputs = [ ncurses zlib ]
-    ++ lib.optionals enableX11 [ gsettings-desktop-schemas ]
-    ++ lib.optionals stdenv.isDarwin [ Cocoa ];
-
-  preBuild = lib.optionalString enableX11 ''
-    sed -i "s|\(OCAMLOPT=.*\)$|\1 -I $(echo "${ocamlPackages.lablgtk3}"/lib/ocaml/*/site-lib/lablgtk3)|" src/Makefile.OCaml
-    sed -i "s|\(OCAMLOPT=.*\)$|\1 -I $(echo "${ocamlPackages.cairo2}"/lib/ocaml/*/site-lib/cairo2)|" src/Makefile.OCaml
-  '' + ''
-    echo -e '\ninstall:\n\tcp $(FSMONITOR)$(EXEC_EXT) $(INSTALLDIR)' >> src/fsmonitor/linux/Makefile
-  '';
-
-  makeFlags = [
-    "INSTALLDIR=$(out)/bin/"
-    "UISTYLE=${if enableX11 then "gtk3" else "text"}"
-  ] ++ lib.optional (!ocamlPackages.ocaml.nativeCompilers) "NATIVE=false";
-
-  preInstall = ''
-    mkdir -p $out/bin
-  '';
-
-  postInstall = lib.optionalString enableX11 ''
-    install -D $src/icons/U.svg $out/share/icons/hicolor/scalable/apps/unison.svg
-  '';
-
-  dontStrip = !ocamlPackages.ocaml.nativeCompilers;
-
-  desktopItems = lib.optional enableX11 (makeDesktopItem {
-    name = finalAttrs.pname;
-    desktopName = "Unison";
-    comment = "Bidirectional file synchronizer";
-    genericName = "File synchronization tool";
-    exec = "unison";
-    icon = "unison";
-    categories = [ "Utility" "FileTools" "GTK" ];
-    startupNotify = true;
-    startupWMClass = "Unison";
-  });
-
-  meta = with lib; {
-    homepage = "https://www.cis.upenn.edu/~bcpierce/unison/";
-    description = "Bidirectional file synchronizer";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ viric ];
-    platforms = platforms.unix;
-    mainProgram = "unison";
-  };
-})
diff --git a/pkgs/by-name/un/unison/package.nix b/pkgs/by-name/un/unison/package.nix
new file mode 100644
index 000000000000..2d68ba5799b4
--- /dev/null
+++ b/pkgs/by-name/un/unison/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, ocamlPackages
+, copyDesktopItems
+, makeDesktopItem
+, wrapGAppsHook
+, gsettings-desktop-schemas
+, enableX11 ? !stdenv.isDarwin
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unison";
+  version = "2.53.4";
+
+  src = fetchFromGitHub {
+    owner = "bcpierce00";
+    repo = "unison";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-nFT6FjlQjh6qx0fepmT4aiQj2SxA7U/as+IU9xXNok0=";
+  };
+
+  strictDeps = true;
+
+  # uimac requires xcode
+  postPatch = ''
+    sed -i -e 's/ macuimaybe//' src/Makefile
+  '';
+
+  nativeBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ]
+    ++ lib.optionals enableX11 [ copyDesktopItems wrapGAppsHook ];
+  buildInputs = lib.optionals enableX11 [ gsettings-desktop-schemas ocamlPackages.lablgtk3 ];
+
+  makeFlags = [ "PREFIX=$(out)" ]
+    ++ lib.optionals (!ocamlPackages.ocaml.nativeCompilers) [ "NATIVE=false" ];
+
+  postInstall = lib.optionalString enableX11 ''
+    install -D $src/icons/U.svg $out/share/icons/hicolor/scalable/apps/unison.svg
+  '';
+
+  dontStrip = !ocamlPackages.ocaml.nativeCompilers;
+
+  desktopItems = lib.optional enableX11 (makeDesktopItem {
+    name = finalAttrs.pname;
+    desktopName = "Unison";
+    comment = "Bidirectional file synchronizer";
+    genericName = "File synchronization tool";
+    exec = "unison-gui";
+    icon = "unison";
+    categories = [ "Utility" "FileTools" "GTK" ];
+    startupNotify = true;
+    startupWMClass = "Unison";
+  });
+
+  meta = with lib; {
+    homepage = "https://www.cis.upenn.edu/~bcpierce/unison/";
+    description = "Bidirectional file synchronizer";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ viric nevivurn ];
+    platforms = platforms.unix;
+    broken = stdenv.isDarwin && enableX11; # unison-gui and uimac are broken on darwin
+    mainProgram = if enableX11 then "unison-gui" else "unison";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00934960d1b0..df3f9ca3d4a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35860,11 +35860,6 @@ with pkgs;
 
   unipicker = callPackage ../applications/misc/unipicker { };
 
-  unison = callPackage ../applications/networking/sync/unison {
-    enableX11 = config.unison.enableX11 or true;
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   unpaper = callPackage ../tools/graphics/unpaper { };
 
   unison-ucm = callPackage ../development/compilers/unison { };
