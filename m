From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yapesdl: migrate to by-name
Date: Sun, 07 Jul 2024 20:55:18 +0000
Message-ID: <325350.patch.f0fd0d645852@nixpkgs.nixlore.dev>
In-Reply-To: <325350@nixpkgs.nixlore.dev>
References: <325350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325350/commits/f0fd0d645852e718b825a6b9f257480b78f04e34
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/yapesdl/default.nix             | 45 -------------------
 pkgs/by-name/ya/yapesdl/package.nix           | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/emulators/yapesdl/default.nix
 create mode 100644 pkgs/by-name/ya/yapesdl/package.nix

diff --git a/pkgs/applications/emulators/yapesdl/default.nix b/pkgs/applications/emulators/yapesdl/default.nix
deleted file mode 100644
index 652b2cff3488..000000000000
--- a/pkgs/applications/emulators/yapesdl/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, SDL2
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "yapesdl";
-  version = "0.71.2";
-
-  src = fetchFromGitHub {
-    owner = "calmopyrin";
-    repo = "yapesdl";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-QGF3aS/YSzdGxHONKyA/iTewEVYsjBAsKARVMXkFV2k=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-  ];
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}c++" ];
-
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 yapesdl -t $out/bin/
-    install -Dm755 README.SDL -t $out/share/doc/yapesdl/
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "http://yape.plus4.net/";
-    description = "Multiplatform Commodore 64 and 264 family emulator";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.isDarwin;
-    mainProgram = "yapesdl";
-  };
-})
diff --git a/pkgs/by-name/ya/yapesdl/package.nix b/pkgs/by-name/ya/yapesdl/package.nix
new file mode 100644
index 000000000000..652b2cff3488
--- /dev/null
+++ b/pkgs/by-name/ya/yapesdl/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, SDL2
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yapesdl";
+  version = "0.71.2";
+
+  src = fetchFromGitHub {
+    owner = "calmopyrin";
+    repo = "yapesdl";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-QGF3aS/YSzdGxHONKyA/iTewEVYsjBAsKARVMXkFV2k=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+  ];
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}c++" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 yapesdl -t $out/bin/
+    install -Dm755 README.SDL -t $out/share/doc/yapesdl/
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "http://yape.plus4.net/";
+    description = "Multiplatform Commodore 64 and 264 family emulator";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+    broken = stdenv.isDarwin;
+    mainProgram = "yapesdl";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04d66f9cb0f6..b6637d448765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2771,8 +2771,6 @@ with pkgs;
 
   xcpc = callPackage ../applications/emulators/xcpc { };
 
-  yapesdl = callPackage ../applications/emulators/yapesdl { };
-
   zsnes = pkgsi686Linux.callPackage ../applications/emulators/zsnes { };
   zsnes2 = pkgsi686Linux.callPackage ../applications/emulators/zsnes/2.x.nix { };
 
