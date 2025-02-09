From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackvoxel: init at 2.5
Date: Sun, 09 Feb 2025 20:22:51 +0000
Message-ID: <380717.patch.03aa4a50071b@nixpkgs.nixlore.dev>
In-Reply-To: <380717@nixpkgs.nixlore.dev>
References: <380717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380717/commits/03aa4a50071bf842d76d3be77da5192ce8d6cd8d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bl/blackvoxel/package.nix      | 64 +++++++++++++++++++++
 pkgs/by-name/bl/blackvoxel/remove-m64.patch | 55 ++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/by-name/bl/blackvoxel/package.nix
 create mode 100644 pkgs/by-name/bl/blackvoxel/remove-m64.patch

diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
new file mode 100644
index 000000000000..12b0b95b4344
--- /dev/null
+++ b/pkgs/by-name/bl/blackvoxel/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeDesktopItem,
+  imagemagick,
+  glew110,
+  SDL_compat,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "blackvoxel";
+  version = "2.5";
+
+  src = fetchFromGitHub {
+    owner = "Blackvoxel";
+    repo = "Blackvoxel";
+    tag = finalAttrs.version;
+    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
+  };
+
+  patches = [ ./remove-m64.patch ];
+
+  enableParallelBuilding = true;
+
+  buildFlags = [ "BV_DATA_LOCATION_DIR=$(out)/data" ];
+
+  nativeBuildInputs = [ imagemagick ];
+
+  buildInputs = [
+    glew110
+    SDL_compat
+  ];
+
+  installFlags = [
+    "doinstall=true BV_DATA_INSTALL_DIR=$(out)/data BV_BINARY_INSTALL_DIR=$(out)/bin"
+  ];
+
+  # data/gui/gametype_back.bmp isn't exactly the official icon but since
+  # there is no official icon we use that one
+  postInstall = ''
+    convert gui/gametype_back.bmp blackvoxel.png
+    install -Dm644 blackvoxel.png $out/share/icons/hicolor/1024x1024/apps/blackvoxel.png
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "blackvoxel";
+      desktopName = "Blackvoxel";
+      exec = "blackvoxel";
+      icon = "blackvoxel";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    description = "A Sci-Fi game with industry and automation";
+    homepage = "https://www.blackvoxel.com";
+    changelog = "https://github.com/Blackvoxel/Blackvoxel/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/bl/blackvoxel/remove-m64.patch b/pkgs/by-name/bl/blackvoxel/remove-m64.patch
new file mode 100644
index 000000000000..012edd193b95
--- /dev/null
+++ b/pkgs/by-name/bl/blackvoxel/remove-m64.patch
@@ -0,0 +1,55 @@
+diff --git a/src/sc_Squirrel3/sq/Makefile b/src/sc_Squirrel3/sq/Makefile
+index 08fb2ef..89d2f9d 100644
+--- a/src/sc_Squirrel3/sq/Makefile
++++ b/src/sc_Squirrel3/sq/Makefile
+@@ -18,10 +18,10 @@ sqprof:
+ 	$(CXX) -O2 -pg -fno-exceptions -fno-rtti -pie -gstabs -g3 -o $(OUT) $(SRCS) $(INCZ) $(LIBZ) $(LIB)
+ 	
+ sq64:
+-	$(CXX) -O2 -s -m64 -fno-exceptions -fno-rtti -D_SQ64 -o $(OUT) $(SRCS) $(INCZ) $(LIBZ) $(LIB)
++	$(CXX) -O2 -s -fno-exceptions -fno-rtti -D_SQ64 -o $(OUT) $(SRCS) $(INCZ) $(LIBZ) $(LIB)
+ 	
+ sq64d:
+-	$(CXX) -O0 -g3 -m64 -fno-exceptions -fno-rtti -D_SQ64 -o $(OUT) $(SRCS) $(INCZ) $(LIBZ) $(LIB)
++	$(CXX) -O0 -g3 -fno-exceptions -fno-rtti -D_SQ64 -o $(OUT) $(SRCS) $(INCZ) $(LIBZ) $(LIB)
+ 	
+ .PHONY: clean mrproper
+ 
+diff --git a/src/sc_Squirrel3/sqstdlib/Makefile b/src/sc_Squirrel3/sqstdlib/Makefile
+index 41ee3f7..4322f46 100644
+--- a/src/sc_Squirrel3/sqstdlib/Makefile
++++ b/src/sc_Squirrel3/sqstdlib/Makefile
+@@ -36,12 +36,12 @@ sqprof:
+ 	rm *.o
+ 	
+ sq64:
+-	$(CC) -O2 -m64 -fno-exceptions -D_SQ64 -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ)
++	$(CC) -O2 -fno-exceptions -D_SQ64 -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ)
+ 	$(AR) rc $(OUT) *.o
+ 	rm *.o
+ 	
+ sq64d:
+-	$(CC) -O0 -g3 -m64 -fno-exceptions -D_SQ64 -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ)
++	$(CC) -O0 -g3 -fno-exceptions -D_SQ64 -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ)
+ 	$(AR) rc $(OUT) *.o
+ 
+ .PHONY: clean mrproper
+diff --git a/src/sc_Squirrel3/squirrel/Makefile b/src/sc_Squirrel3/squirrel/Makefile
+index be2c281..80c4681 100644
+--- a/src/sc_Squirrel3/squirrel/Makefile
++++ b/src/sc_Squirrel3/squirrel/Makefile
+@@ -47,12 +47,12 @@ sqprof:
+ 	rm *.o
+ 
+ sq64:
+-	$(CC) -O2 -m64 -D_SQ64 -fno-exceptions -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ) $(DEFS)
++	$(CC) -O2 -D_SQ64 -fno-exceptions -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ) $(DEFS)
+ 	$(AR) rc $(OUT) *.o
+ 	rm *.o
+ 
+ sq64d:
+-	$(CC) -O0 -g3 -m64 -D_SQ64 -fno-exceptions -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ) $(DEFS)
++	$(CC) -O0 -g3 -D_SQ64 -fno-exceptions -fno-rtti -Wall -fno-strict-aliasing -c $(SRCS) $(INCZ) $(DEFS)
+ 	$(AR) rc $(OUT) *.o
+ 
+ .PHONY: clean mrproper
