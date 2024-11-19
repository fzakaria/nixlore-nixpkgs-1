From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nzportable-assets: split off into its own derivation
Date: Tue, 19 Nov 2024 08:50:01 +0000
Message-ID: <357199.patch.bc02f25073fb@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/bc02f25073fb839007de12887da7652f5555a6d3
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable-assets/package.nix | 44 +++++++++++++++++++
 pkgs/by-name/nz/nzportable/assets.nix         | 44 -------------------
 2 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/nz/nzportable-assets/package.nix
 delete mode 100644 pkgs/by-name/nz/nzportable/assets.nix

diff --git a/pkgs/by-name/nz/nzportable-assets/package.nix b/pkgs/by-name/nz/nzportable-assets/package.nix
new file mode 100644
index 000000000000..c002f5c12151
--- /dev/null
+++ b/pkgs/by-name/nz/nzportable-assets/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "nzp-assets";
+  version = "0-unstable-2024-09-28-13-34-48";
+
+  src = fetchFromGitHub {
+    owner = "nzp-team";
+    repo = "assets";
+    rev = "4a7b1b787061c1c7c17ab3b59a8e0e0f44c9546f";
+    hash = "sha256-gCTC/76r0ITIDLIph9uivq0ZJGaPUmlBGizdCUxJrng=";
+  };
+
+  outputs = [
+    "out"
+    "pc"
+  ];
+
+  # TODO: add more outputs for other ports
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r common/* $out
+
+    mkdir -p $pc
+    cp -r pc/* $pc
+    chmod -R +w $pc/nzp
+    cp -r $out/* $pc/nzp
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Game asset repository for Nazi Zombies: Portable";
+    homepage = "https://github.com/nzp-team/assets";
+    license = with lib.licenses; [ cc-by-sa-40 ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
diff --git a/pkgs/by-name/nz/nzportable/assets.nix b/pkgs/by-name/nz/nzportable/assets.nix
deleted file mode 100644
index c002f5c12151..000000000000
--- a/pkgs/by-name/nz/nzportable/assets.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-stdenvNoCC.mkDerivation {
-  pname = "nzp-assets";
-  version = "0-unstable-2024-09-28-13-34-48";
-
-  src = fetchFromGitHub {
-    owner = "nzp-team";
-    repo = "assets";
-    rev = "4a7b1b787061c1c7c17ab3b59a8e0e0f44c9546f";
-    hash = "sha256-gCTC/76r0ITIDLIph9uivq0ZJGaPUmlBGizdCUxJrng=";
-  };
-
-  outputs = [
-    "out"
-    "pc"
-  ];
-
-  # TODO: add more outputs for other ports
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r common/* $out
-
-    mkdir -p $pc
-    cp -r pc/* $pc
-    chmod -R +w $pc/nzp
-    cp -r $out/* $pc/nzp
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Game asset repository for Nazi Zombies: Portable";
-    homepage = "https://github.com/nzp-team/assets";
-    license = with lib.licenses; [ cc-by-sa-40 ];
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ pluiedev ];
-  };
-}
