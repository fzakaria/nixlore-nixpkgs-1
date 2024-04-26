From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chocolate-doom: migrate to by-name
Date: Fri, 26 Apr 2024 16:19:44 +0000
Message-ID: <307009.patch.7032b9c05ba9@nixpkgs.nixlore.dev>
In-Reply-To: <307009@nixpkgs.nixlore.dev>
References: <307009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307009/commits/7032b9c05ba9f8f8f9a9e02a87e1cddf35a6b40c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chocolate-doom/package.nix    | 66 +++++++++++++++++++
 .../doom-ports/chocolate-doom/default.nix     | 66 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ch/chocolate-doom/package.nix
 delete mode 100644 pkgs/games/doom-ports/chocolate-doom/default.nix

diff --git a/pkgs/by-name/ch/chocolate-doom/package.nix b/pkgs/by-name/ch/chocolate-doom/package.nix
new file mode 100644
index 000000000000..277fa9121598
--- /dev/null
+++ b/pkgs/by-name/ch/chocolate-doom/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  SDL2,
+  SDL2_mixer,
+  SDL2_net,
+  autoreconfHook,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  python3,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chocolate-doom";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "chocolate-doom";
+    repo = "chocolate-doom";
+    rev = "chocolate-doom-${finalAttrs.version}";
+    hash = "sha256-VxbhaRMzj9oFakuH8mw36IPgBctYPajURrawRBrEjP4=";
+  };
+
+  patches = [
+    # Pull upstream patch to fix builx against gcc-10:
+    #   https://github.com/chocolate-doom/chocolate-doom/pull/1257
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://github.com/chocolate-doom/chocolate-doom/commit/a8fd4b1f563d24d4296c3e8225c8404e2724d4c2.patch";
+      hash = "sha256-EvYIswWqOxCPzPQE+vzjz9cbwtMKXIyRLV6Lkuzzq7Y=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    SDL2_net
+  ];
+
+  outputs = [ "out" "man" ];
+
+  enableParallelBuilding = true;
+
+  strictDeps = true;
+
+  postPatch = ''
+    sed -i -e 's#/games#/bin#g' src{,/setup}/Makefile.am
+    patchShebangs --build man/{simplecpp,docgen}
+  '';
+
+  meta = {
+    homepage = "http://chocolate-doom.org/";
+    description = "A Doom source port that accurately reproduces the experience of Doom as it was played in the 1990s";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    hydraPlatforms = lib.platforms.linux; # darwin times out
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+})
diff --git a/pkgs/games/doom-ports/chocolate-doom/default.nix b/pkgs/games/doom-ports/chocolate-doom/default.nix
deleted file mode 100644
index 277fa9121598..000000000000
--- a/pkgs/games/doom-ports/chocolate-doom/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  SDL2,
-  SDL2_mixer,
-  SDL2_net,
-  autoreconfHook,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  python3,
-  stdenv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "chocolate-doom";
-  version = "3.0.1";
-
-  src = fetchFromGitHub {
-    owner = "chocolate-doom";
-    repo = "chocolate-doom";
-    rev = "chocolate-doom-${finalAttrs.version}";
-    hash = "sha256-VxbhaRMzj9oFakuH8mw36IPgBctYPajURrawRBrEjP4=";
-  };
-
-  patches = [
-    # Pull upstream patch to fix builx against gcc-10:
-    #   https://github.com/chocolate-doom/chocolate-doom/pull/1257
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/chocolate-doom/chocolate-doom/commit/a8fd4b1f563d24d4296c3e8225c8404e2724d4c2.patch";
-      hash = "sha256-EvYIswWqOxCPzPQE+vzjz9cbwtMKXIyRLV6Lkuzzq7Y=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_mixer
-    SDL2_net
-  ];
-
-  outputs = [ "out" "man" ];
-
-  enableParallelBuilding = true;
-
-  strictDeps = true;
-
-  postPatch = ''
-    sed -i -e 's#/games#/bin#g' src{,/setup}/Makefile.am
-    patchShebangs --build man/{simplecpp,docgen}
-  '';
-
-  meta = {
-    homepage = "http://chocolate-doom.org/";
-    description = "A Doom source port that accurately reproduces the experience of Doom as it was played in the 1990s";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    hydraPlatforms = lib.platforms.linux; # darwin times out
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c855e31dc2cc..59fb37120698 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36548,8 +36548,6 @@ with pkgs;
 
   doomrunner = qt5.callPackage ../games/doom-ports/doomrunner { };
 
-  chocolate-doom = callPackage ../games/doom-ports/chocolate-doom { };
-
   crispy-doom = callPackage ../games/doom-ports/crispy-doom { };
 
   eureka-editor = callPackage ../games/doom-ports/eureka-editor { };
