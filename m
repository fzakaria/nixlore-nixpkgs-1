From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blackvoxel: init at 2.5
Date: Sun, 02 Mar 2025 19:25:37 +0000
Message-ID: <386453.patch.86290471a72b@nixpkgs.nixlore.dev>
In-Reply-To: <386453@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453/commits/86290471a72b06e67de5eaee1aa55e44fc47b65b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/bl/blackvoxel/package.nix | 84 ++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/bl/blackvoxel/package.nix

diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
new file mode 100644
index 000000000000..f5d23abf41bd
--- /dev/null
+++ b/pkgs/by-name/bl/blackvoxel/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeDesktopItem,
+  imagemagick,
+  glew110,
+  SDL_compat,
+  nix-update-script,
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
+  nativeBuildInputs = [ imagemagick ];
+
+  buildInputs = [
+    glew110
+    SDL_compat
+  ];
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    substituteInPlace src/sc_Squirrel3/sq/Makefile --replace-fail " -m64" ""
+    substituteInPlace src/sc_Squirrel3/sqstdlib/Makefile --replace-fail " -m64" ""
+    substituteInPlace src/sc_Squirrel3/squirrel/Makefile --replace-fail " -m64" ""
+  '';
+
+  buildFlags = [ "BV_DATA_LOCATION_DIR=${placeholder "out"}/data" ];
+
+  # data/gui/gametype_back.bmp isn't exactly the official icon but since
+  # there is no official icon we use that one
+  postBuild = ''
+    convert gui/gametype_back.bmp blackvoxel.png
+  '';
+
+  installFlags = [
+    "doinstall=true"
+    "BV_DATA_INSTALL_DIR=${placeholder "out"}/data"
+    "BV_BINARY_INSTALL_DIR=${placeholder "out"}/bin"
+  ];
+
+  postInstall = ''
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
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Sci-Fi game with industry and automation";
+    homepage = "https://www.blackvoxel.com";
+    changelog = "https://github.com/Blackvoxel/Blackvoxel/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      # blackvoxel
+      gpl3Plus
+      # Squirrel
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+      marcin-serwin
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
