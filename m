From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] blackshades: migrate to by-name
Date: Sat, 27 Apr 2024 17:23:00 +0000
Message-ID: <307268.patch.ed26ccbf9cf2@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/ed26ccbf9cf26a97642505a98ee545e705247327
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackshades/package.nix | 43 +++++++++++++++++++++++++
 pkgs/games/blackshades/default.nix      | 43 -------------------------
 pkgs/top-level/all-packages.nix         |  2 +-
 3 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/bl/blackshades/package.nix
 delete mode 100644 pkgs/games/blackshades/default.nix

diff --git a/pkgs/by-name/bl/blackshades/package.nix b/pkgs/by-name/bl/blackshades/package.nix
new file mode 100644
index 000000000000..146a207054dd
--- /dev/null
+++ b/pkgs/by-name/bl/blackshades/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, glfw
+, libGL
+, libGLU
+, libsndfile
+, openal
+, zig
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "blackshades";
+  version = "2.5.1";
+
+  src = fetchFromSourcehut {
+    owner = "~cnx";
+    repo = "blackshades";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-qdpXpuXHr9w2XMfgOVveWv3JoqdJHVB8TCqZdyaw/DM=";
+  };
+
+  nativeBuildInputs = [ zig.hook ];
+
+  buildInputs = [
+    glfw
+    libGLU
+    libGL
+    libsndfile
+    openal
+  ];
+
+  meta = {
+    homepage = "https://sr.ht/~cnx/blackshades";
+    description = "A psychic bodyguard FPS";
+    changelog = "https://git.sr.ht/~cnx/blackshades/refs/${finalAttrs.version}";
+    mainProgram = "blackshades";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ McSinyx viric ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/games/blackshades/default.nix b/pkgs/games/blackshades/default.nix
deleted file mode 100644
index 146a207054dd..000000000000
--- a/pkgs/games/blackshades/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, fetchFromSourcehut
-, glfw
-, libGL
-, libGLU
-, libsndfile
-, openal
-, zig
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "blackshades";
-  version = "2.5.1";
-
-  src = fetchFromSourcehut {
-    owner = "~cnx";
-    repo = "blackshades";
-    rev = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-qdpXpuXHr9w2XMfgOVveWv3JoqdJHVB8TCqZdyaw/DM=";
-  };
-
-  nativeBuildInputs = [ zig.hook ];
-
-  buildInputs = [
-    glfw
-    libGLU
-    libGL
-    libsndfile
-    openal
-  ];
-
-  meta = {
-    homepage = "https://sr.ht/~cnx/blackshades";
-    description = "A psychic bodyguard FPS";
-    changelog = "https://git.sr.ht/~cnx/blackshades/refs/${finalAttrs.version}";
-    mainProgram = "blackshades";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ McSinyx viric ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 921743cb6dcf..9e9a3c9aa670 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36578,7 +36578,7 @@ with pkgs;
     inherit (perlPackages) PathTiny;
   };
 
-  blackshades = callPackage ../games/blackshades {
+  blackshades = callPackage ../by-name/bl/blackshades/package.nix {
     zig = zig_0_11;
   };
 
