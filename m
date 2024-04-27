From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] mepo: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:06 +0000
Message-ID: <307268.patch.e37da5b5cc24@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/e37da5b5cc24be4af5de2bff065dc3d9c9ba953b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mepo/default.nix | 98 -------------------------
 pkgs/by-name/me/mepo/package.nix        | 98 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 99 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/misc/mepo/default.nix
 create mode 100644 pkgs/by-name/me/mepo/package.nix

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
deleted file mode 100644
index 835dbc3d6bd3..000000000000
--- a/pkgs/applications/misc/mepo/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, SDL2
-, SDL2_gfx
-, SDL2_image
-, SDL2_ttf
-, busybox
-, curl
-, findutils
-, geoclue2-with-demo-agent
-, gpsd
-, jq
-, makeWrapper
-, ncurses
-, pkg-config
-, util-linux
-, xwininfo
-, zenity
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mepo";
-  version = "1.2.0";
-
-  src = fetchFromSourcehut {
-    owner = "~mil";
-    repo = "mepo";
-    rev = finalAttrs.version;
-    hash = "sha256-sxN7yTnk3KDAkP/d3miKa2bEgB3AUaf9/M9ajJyRt3g=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    zig.hook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    curl
-    SDL2
-    SDL2_gfx
-    SDL2_image
-    SDL2_ttf
-    jq
-    ncurses
-  ];
-
-  doCheck = true;
-
-  postInstall = ''
-    install -d $out/share/man/man1
-    $out/bin/mepo -docman > $out/share/man/man1/mepo.1
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/mepo_ui_menu_user_pin_updater.sh \
-      --replace /usr/libexec/geoclue-2.0 ${geoclue2-with-demo-agent}/libexec/geoclue-2.0
-    substituteInPlace $out/bin/mepo_ui_central_menu.sh \
-      --replace "grep mepo_" "grep '^\.mepo_\|^mepo_'" \
-      --replace " ls " " ls -a " #circumvent wrapping for script detection
-    for program in $out/bin/* ; do
-      wrapProgram $program \
-        --suffix PATH : $out/bin:${lib.makeBinPath ([
-          busybox
-          curl
-          findutils
-          gpsd
-          jq
-          ncurses
-          util-linux
-          xwininfo
-          zenity
-        ])}
-    done
-  '';
-
-  meta = {
-    homepage = "https://mepo.milesalan.com";
-    description = "Fast, simple, and hackable OSM map viewer";
-    longDescription = ''
-      Mepo is a fast, simple, and hackable OSM map viewer for desktop & mobile
-      Linux devices (like the PinePhone, Librem 5, postmarketOS devices etc.)
-      and both environment's various user interfaces (Wayland & X
-      inclusive). Environments supported include Phosh, Sxmo, Plasma Mobile,
-      desktop X, and desktop Wayland. Mepo works both offline and online,
-      features a minimalist both touch/mouse and keyboard compatible interface,
-      and offers a UNIX-philosophy inspired underlying design, exposing a
-      powerful command language called Mepolang capable of being scripted to
-      provide things like custom bounding-box search scripts, bookmarks, and
-      more.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ sikmir McSinyx laalsaas ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/me/mepo/package.nix b/pkgs/by-name/me/mepo/package.nix
new file mode 100644
index 000000000000..835dbc3d6bd3
--- /dev/null
+++ b/pkgs/by-name/me/mepo/package.nix
@@ -0,0 +1,98 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, SDL2
+, SDL2_gfx
+, SDL2_image
+, SDL2_ttf
+, busybox
+, curl
+, findutils
+, geoclue2-with-demo-agent
+, gpsd
+, jq
+, makeWrapper
+, ncurses
+, pkg-config
+, util-linux
+, xwininfo
+, zenity
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mepo";
+  version = "1.2.0";
+
+  src = fetchFromSourcehut {
+    owner = "~mil";
+    repo = "mepo";
+    rev = finalAttrs.version;
+    hash = "sha256-sxN7yTnk3KDAkP/d3miKa2bEgB3AUaf9/M9ajJyRt3g=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    zig.hook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    curl
+    SDL2
+    SDL2_gfx
+    SDL2_image
+    SDL2_ttf
+    jq
+    ncurses
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    install -d $out/share/man/man1
+    $out/bin/mepo -docman > $out/share/man/man1/mepo.1
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/bin/mepo_ui_menu_user_pin_updater.sh \
+      --replace /usr/libexec/geoclue-2.0 ${geoclue2-with-demo-agent}/libexec/geoclue-2.0
+    substituteInPlace $out/bin/mepo_ui_central_menu.sh \
+      --replace "grep mepo_" "grep '^\.mepo_\|^mepo_'" \
+      --replace " ls " " ls -a " #circumvent wrapping for script detection
+    for program in $out/bin/* ; do
+      wrapProgram $program \
+        --suffix PATH : $out/bin:${lib.makeBinPath ([
+          busybox
+          curl
+          findutils
+          gpsd
+          jq
+          ncurses
+          util-linux
+          xwininfo
+          zenity
+        ])}
+    done
+  '';
+
+  meta = {
+    homepage = "https://mepo.milesalan.com";
+    description = "Fast, simple, and hackable OSM map viewer";
+    longDescription = ''
+      Mepo is a fast, simple, and hackable OSM map viewer for desktop & mobile
+      Linux devices (like the PinePhone, Librem 5, postmarketOS devices etc.)
+      and both environment's various user interfaces (Wayland & X
+      inclusive). Environments supported include Phosh, Sxmo, Plasma Mobile,
+      desktop X, and desktop Wayland. Mepo works both offline and online,
+      features a minimalist both touch/mouse and keyboard compatible interface,
+      and offers a UNIX-philosophy inspired underlying design, exposing a
+      powerful command language called Mepolang capable of being scripted to
+      provide things like custom bounding-box search scripts, bookmarks, and
+      more.
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ sikmir McSinyx laalsaas ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5981174b730d..0c0dc5fd57e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32778,7 +32778,7 @@ with pkgs;
 
   merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
 
-  mepo = callPackage ../applications/misc/mepo {
+  mepo = callPackage ../by-name/me/mepo/package.nix {
     inherit (gnome) zenity;
     zig = zig_0_11;
   };
