From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sanjuuni: move to pkgs/by-name
Date: Fri, 28 Jun 2024 22:15:48 +0000
Message-ID: <323251.patch.ed8078b92dce@nixpkgs.nixlore.dev>
In-Reply-To: <323251@nixpkgs.nixlore.dev>
References: <323251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323251/commits/ed8078b92dcefa7b8e499b877546ab21adddf9fa
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sanjuuni/package.nix     | 62 ++++++++++++++++++++++++
 pkgs/tools/graphics/sanjuuni/default.nix | 62 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/sa/sanjuuni/package.nix
 delete mode 100644 pkgs/tools/graphics/sanjuuni/default.nix

diff --git a/pkgs/by-name/sa/sanjuuni/package.nix b/pkgs/by-name/sa/sanjuuni/package.nix
new file mode 100644
index 000000000000..023492cbf1cd
--- /dev/null
+++ b/pkgs/by-name/sa/sanjuuni/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, pkg-config
+, autoreconfHook
+, ffmpeg
+, poco
+, ocl-icd
+, opencl-clhpp
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sanjuuni";
+  version = "0.4";
+
+  src = fetchFromGitHub {
+    owner = "MCJack123";
+    repo = "sanjuuni";
+    rev = version;
+    sha256 = "sha256-wgtyrik4Z5AXd8MHkiMuxMpGh/xcEtNqivyhvL68aac=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "build-with-cxx17.patch";
+      url = "https://github.com/MCJack123/sanjuuni/commit/f2164bc18935bcf63ee5b0a82087bc91f7fd258d.patch";
+      hash = "sha256-MjDeAiB3WkemCRYzgOHzHlbPUoI4DHEYe28xIIC+c7I=";
+      excludes = [ "configure" ]; # conflicts with release tarball; we manually regenerate this
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    poco
+    ocl-icd
+    opencl-clhpp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 sanjuuni $out/bin/sanjuuni
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/MCJack123/sanjuuni";
+    description = "Command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";
+    changelog = "https://github.com/MCJack123/sanjuuni/releases/tag/${version}";
+    maintainers = [ maintainers.tomodachi94 ];
+    license = licenses.gpl2Plus;
+    broken = stdenv.isDarwin;
+    mainProgram = "sanjuuni";
+  };
+}
diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
deleted file mode 100644
index 023492cbf1cd..000000000000
--- a/pkgs/tools/graphics/sanjuuni/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, pkg-config
-, autoreconfHook
-, ffmpeg
-, poco
-, ocl-icd
-, opencl-clhpp
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sanjuuni";
-  version = "0.4";
-
-  src = fetchFromGitHub {
-    owner = "MCJack123";
-    repo = "sanjuuni";
-    rev = version;
-    sha256 = "sha256-wgtyrik4Z5AXd8MHkiMuxMpGh/xcEtNqivyhvL68aac=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "build-with-cxx17.patch";
-      url = "https://github.com/MCJack123/sanjuuni/commit/f2164bc18935bcf63ee5b0a82087bc91f7fd258d.patch";
-      hash = "sha256-MjDeAiB3WkemCRYzgOHzHlbPUoI4DHEYe28xIIC+c7I=";
-      excludes = [ "configure" ]; # conflicts with release tarball; we manually regenerate this
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    ffmpeg
-    poco
-    ocl-icd
-    opencl-clhpp
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 sanjuuni $out/bin/sanjuuni
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/MCJack123/sanjuuni";
-    description = "Command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";
-    changelog = "https://github.com/MCJack123/sanjuuni/releases/tag/${version}";
-    maintainers = [ maintainers.tomodachi94 ];
-    license = licenses.gpl2Plus;
-    broken = stdenv.isDarwin;
-    mainProgram = "sanjuuni";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4227b56896a1..cfefbf58b46c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12615,8 +12615,6 @@ with pkgs;
 
   sanctity = callPackage ../tools/misc/sanctity { };
 
-  sanjuuni = callPackage ../tools/graphics/sanjuuni { };
-
   sasquatch = callPackage ../tools/filesystems/sasquatch { };
 
   sasview = libsForQt5.callPackage ../applications/science/misc/sasview { };
