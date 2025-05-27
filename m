From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] solarus: move to by-name
Date: Tue, 27 May 2025 16:22:42 +0000
Message-ID: <411457.patch.f3422b9f78b6@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/f3422b9f78b6ec29a80d1fad3e7057af2f3f9a36
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/so/solarus/package.nix | 77 +++++++++++++++++++++++++++++
 pkgs/games/solarus/default.nix      | 77 -----------------------------
 pkgs/top-level/all-packages.nix     |  1 -
 3 files changed, 77 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/so/solarus/package.nix
 delete mode 100644 pkgs/games/solarus/default.nix

diff --git a/pkgs/by-name/so/solarus/package.nix b/pkgs/by-name/so/solarus/package.nix
new file mode 100644
index 000000000000..a2b7bb295a39
--- /dev/null
+++ b/pkgs/by-name/so/solarus/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  cmake,
+  ninja,
+  luajit,
+  SDL2,
+  SDL2_image,
+  SDL2_ttf,
+  physfs,
+  glm,
+  openal,
+  libmodplug,
+  libvorbis,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "solarus";
+  version = "2.0.0";
+
+  src = fetchFromGitLab {
+    owner = "solarus-games";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Kfg4pFZrEhsIU4RQlOox3hMpk2PXbOzrkwDElPGnDjA=";
+  };
+
+  patches = [
+    # https://gitlab.com/solarus-games/solarus/-/merge_requests/1570
+    (fetchpatch {
+      url = "https://gitlab.com/solarus-games/solarus/-/commit/8e1eee51cbfa5acf2511b059739153065b0ba21d.patch";
+      hash = "sha256-KevGavtUhpHRt85WLh9ApmZ8a+NeWB1zDDHKGT08yhQ=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+  buildInputs = [
+    luajit
+    SDL2
+    SDL2_image
+    SDL2_ttf
+    physfs
+    openal
+    libmodplug
+    libvorbis
+    glm
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGLM_ENABLE_EXPERIMENTAL")
+    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/share")
+  ];
+
+  meta = with lib; {
+    description = "Zelda-like ARPG game engine";
+    longDescription = ''
+      Solarus is a game engine for Zelda-like ARPG games written in lua.
+      Many full-fledged games have been writen for the engine.
+    '';
+    homepage = "https://www.solarus-games.org";
+    license = licenses.gpl3;
+    maintainers = [ ];
+    platforms = platforms.linux;
+  };
+
+}
diff --git a/pkgs/games/solarus/default.nix b/pkgs/games/solarus/default.nix
deleted file mode 100644
index a2b7bb295a39..000000000000
--- a/pkgs/games/solarus/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  fetchpatch,
-  cmake,
-  ninja,
-  luajit,
-  SDL2,
-  SDL2_image,
-  SDL2_ttf,
-  physfs,
-  glm,
-  openal,
-  libmodplug,
-  libvorbis,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "solarus";
-  version = "2.0.0";
-
-  src = fetchFromGitLab {
-    owner = "solarus-games";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-Kfg4pFZrEhsIU4RQlOox3hMpk2PXbOzrkwDElPGnDjA=";
-  };
-
-  patches = [
-    # https://gitlab.com/solarus-games/solarus/-/merge_requests/1570
-    (fetchpatch {
-      url = "https://gitlab.com/solarus-games/solarus/-/commit/8e1eee51cbfa5acf2511b059739153065b0ba21d.patch";
-      hash = "sha256-KevGavtUhpHRt85WLh9ApmZ8a+NeWB1zDDHKGT08yhQ=";
-    })
-  ];
-
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-  buildInputs = [
-    luajit
-    SDL2
-    SDL2_image
-    SDL2_ttf
-    physfs
-    openal
-    libmodplug
-    libvorbis
-    glm
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGLM_ENABLE_EXPERIMENTAL")
-    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "${placeholder "lib"}/share")
-  ];
-
-  meta = with lib; {
-    description = "Zelda-like ARPG game engine";
-    longDescription = ''
-      Solarus is a game engine for Zelda-like ARPG games written in lua.
-      Many full-fledged games have been writen for the engine.
-    '';
-    homepage = "https://www.solarus-games.org";
-    license = licenses.gpl3;
-    maintainers = [ ];
-    platforms = platforms.linux;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b945cd5a5a19..9ced05d1b177 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15290,7 +15290,6 @@ with pkgs;
   };
 
   # solarus and solarus-quest-editor must use the same version of Qt.
-  solarus = callPackage ../games/solarus { };
   solarus-quest-editor = callPackage ../development/tools/solarus-quest-editor { };
 
   # You still can override by passing more arguments.
