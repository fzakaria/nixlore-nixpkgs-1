From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] find-billy: migrate to by-name
Date: Sun, 21 Apr 2024 16:52:27 +0000
Message-ID: <305792.patch.9ba704d1a249@nixpkgs.nixlore.dev>
In-Reply-To: <305792@nixpkgs.nixlore.dev>
References: <305792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305792/commits/9ba704d1a249f3fed0d113cd6909c0320c6d4680
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/find-billy/package.nix | 70 ++++++++++++++++++++++++++
 pkgs/games/find-billy/default.nix      | 70 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/fi/find-billy/package.nix
 delete mode 100644 pkgs/games/find-billy/default.nix

diff --git a/pkgs/by-name/fi/find-billy/package.nix b/pkgs/by-name/fi/find-billy/package.nix
new file mode 100644
index 000000000000..89d89dd104f3
--- /dev/null
+++ b/pkgs/by-name/fi/find-billy/package.nix
@@ -0,0 +1,70 @@
+{ stdenv
+, lib
+, fetchFromGitea
+, godot3-headless
+, godot3-export-templates
+, godot3
+, makeWrapper
+, just
+, inkscape
+, imagemagick
+}:
+
+stdenv.mkDerivation rec {
+  pname = "find-billy";
+  version = "0.37.3";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "annaaurora";
+    repo = "Find-Billy";
+    rev = "v${version}";
+    hash = "sha256-z1GR5W67LJb5z+u/qeFZreMK4B6PjB18coecLCYFHy8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ godot3-headless makeWrapper just inkscape imagemagick ];
+
+  postPatch = ''
+    substituteInPlace export_presets.cfg --replace 'res://build/icons/usr/share/icons/hicolor' $out/share/icons/hicolor
+    substituteInPlace project.godot --replace 'res://build/icons/usr/share/icons/hicolor' $out/share/icons/hicolor
+
+    substituteInPlace justfile --replace '{{build_icons_dir}}/usr' $out
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Cannot create file `/homeless-shelter/.config/godot/projects/...`
+    export HOME=$TMPDIR
+    # Link the export-templates to the expected location. The `--export` option expects the templates in the home directory.
+    mkdir -p $HOME/.local/share/godot
+    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
+
+    mkdir -p $out/share/find-billy
+    godot3-headless --export-pack 'Linux/X11' $out/share/${pname}/${pname}.pck
+    makeWrapper ${godot3}/bin/godot3 $out/bin/${pname} \
+      --add-flags "--main-pack" \
+      --add-flags "$out/share/${pname}/${pname}.pck"
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    just build-icons
+    install -D ${pname}.desktop -t $out/share/applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A 2 dimensional Pixel Art Jump & Run";
+    homepage = "https://codeberg.org/annaaurora/Find-Billy";
+    license = licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.annaaurora ];
+  };
+}
diff --git a/pkgs/games/find-billy/default.nix b/pkgs/games/find-billy/default.nix
deleted file mode 100644
index 89d89dd104f3..000000000000
--- a/pkgs/games/find-billy/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitea
-, godot3-headless
-, godot3-export-templates
-, godot3
-, makeWrapper
-, just
-, inkscape
-, imagemagick
-}:
-
-stdenv.mkDerivation rec {
-  pname = "find-billy";
-  version = "0.37.3";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "annaaurora";
-    repo = "Find-Billy";
-    rev = "v${version}";
-    hash = "sha256-z1GR5W67LJb5z+u/qeFZreMK4B6PjB18coecLCYFHy8=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ godot3-headless makeWrapper just inkscape imagemagick ];
-
-  postPatch = ''
-    substituteInPlace export_presets.cfg --replace 'res://build/icons/usr/share/icons/hicolor' $out/share/icons/hicolor
-    substituteInPlace project.godot --replace 'res://build/icons/usr/share/icons/hicolor' $out/share/icons/hicolor
-
-    substituteInPlace justfile --replace '{{build_icons_dir}}/usr' $out
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    # Cannot create file `/homeless-shelter/.config/godot/projects/...`
-    export HOME=$TMPDIR
-    # Link the export-templates to the expected location. The `--export` option expects the templates in the home directory.
-    mkdir -p $HOME/.local/share/godot
-    ln -s ${godot3-export-templates}/share/godot/templates $HOME/.local/share/godot
-
-    mkdir -p $out/share/find-billy
-    godot3-headless --export-pack 'Linux/X11' $out/share/${pname}/${pname}.pck
-    makeWrapper ${godot3}/bin/godot3 $out/bin/${pname} \
-      --add-flags "--main-pack" \
-      --add-flags "$out/share/${pname}/${pname}.pck"
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    just build-icons
-    install -D ${pname}.desktop -t $out/share/applications
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "A 2 dimensional Pixel Art Jump & Run";
-    homepage = "https://codeberg.org/annaaurora/Find-Billy";
-    license = licenses.gpl3Plus;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ maintainers.annaaurora ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f905a26ffdf0..040fa763bf61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1028,8 +1028,6 @@ with pkgs;
     prefetch-yarn-deps
     fetchYarnDeps;
 
-  find-billy = callPackage ../games/find-billy { };
-
   find-cursor = callPackage ../tools/X11/find-cursor { };
 
   flare-floss = callPackage ../tools/security/flare-floss { };
