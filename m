From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencomposite{,-helper}: move to pkgs/by-name
Date: Thu, 14 Mar 2024 04:14:12 +0000
Message-ID: <295796.patch.fe9f697fc469@nixpkgs.nixlore.dev>
In-Reply-To: <295796@nixpkgs.nixlore.dev>
References: <295796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295796/commits/fe9f697fc469e944868a853db392b1996d232918
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opencomposite-helper/package.nix       | 18 +++++
 pkgs/by-name/op/opencomposite/package.nix     | 65 +++++++++++++++++++
 .../libraries/opencomposite/default.nix       | 65 -------------------
 .../libraries/opencomposite/helper.nix        | 18 -----
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 83 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/op/opencomposite-helper/package.nix
 create mode 100644 pkgs/by-name/op/opencomposite/package.nix
 delete mode 100644 pkgs/development/libraries/opencomposite/default.nix
 delete mode 100644 pkgs/development/libraries/opencomposite/helper.nix

diff --git a/pkgs/by-name/op/opencomposite-helper/package.nix b/pkgs/by-name/op/opencomposite-helper/package.nix
new file mode 100644
index 000000000000..f19f5e868139
--- /dev/null
+++ b/pkgs/by-name/op/opencomposite-helper/package.nix
@@ -0,0 +1,18 @@
+{ writeShellApplication
+
+, monado
+, opencomposite
+}:
+writeShellApplication {
+  name = "opencomposite-helper";
+  text = ''
+    # Tell Proton to use OpenComposite instead of OpenVR
+    export VR_OVERRIDE=${opencomposite}/lib/opencomposite
+    # Help OpenComposite find the OpenXR runtime
+    export XR_RUNTIME_JSON=${monado}/share/openxr/1/openxr_monado.json
+    # Tell Steam Pressure Vessel to allow access to Monado
+    export PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/monado_comp_ipc
+    exec "$@"
+  '';
+}
+
diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
new file mode 100644
index 000000000000..dff4e5988cda
--- /dev/null
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+
+, cmake
+
+, glm
+, libGL
+, openxr-loader
+, python3
+, vulkan-headers
+, vulkan-loader
+, xorg
+
+, nix-update-script
+}:
+
+stdenv.mkDerivation {
+  pname = "opencomposite";
+  version = "unstable-2024-03-04";
+
+  src = fetchFromGitLab {
+    owner = "znixian";
+    repo = "OpenOVR";
+    rev = "1bfdf67358add5f573efedbec1fa65d18b790e0e";
+    hash = "sha256-qF5oMI9B5a1oE2gQb/scbom/39Efccja0pTPHHaHMA8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    glm
+    libGL
+    openxr-loader
+    python3
+    vulkan-headers
+    vulkan-loader
+    xorg.libX11
+  ];
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_OPENXR=ON"
+    "-DUSE_SYSTEM_GLM=ON"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/opencomposite
+    cp -r bin/ $out/lib/opencomposite
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=openxr" ];
+  };
+
+  meta = with lib; {
+    description = "Reimplementation of OpenVR, translating calls to OpenXR";
+    homepage = "https://gitlab.com/znixian/OpenOVR";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/development/libraries/opencomposite/default.nix b/pkgs/development/libraries/opencomposite/default.nix
deleted file mode 100644
index dff4e5988cda..000000000000
--- a/pkgs/development/libraries/opencomposite/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-
-, cmake
-
-, glm
-, libGL
-, openxr-loader
-, python3
-, vulkan-headers
-, vulkan-loader
-, xorg
-
-, nix-update-script
-}:
-
-stdenv.mkDerivation {
-  pname = "opencomposite";
-  version = "unstable-2024-03-04";
-
-  src = fetchFromGitLab {
-    owner = "znixian";
-    repo = "OpenOVR";
-    rev = "1bfdf67358add5f573efedbec1fa65d18b790e0e";
-    hash = "sha256-qF5oMI9B5a1oE2gQb/scbom/39Efccja0pTPHHaHMA8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    glm
-    libGL
-    openxr-loader
-    python3
-    vulkan-headers
-    vulkan-loader
-    xorg.libX11
-  ];
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_OPENXR=ON"
-    "-DUSE_SYSTEM_GLM=ON"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib/opencomposite
-    cp -r bin/ $out/lib/opencomposite
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch=openxr" ];
-  };
-
-  meta = with lib; {
-    description = "Reimplementation of OpenVR, translating calls to OpenXR";
-    homepage = "https://gitlab.com/znixian/OpenOVR";
-    license = with licenses; [ gpl3Only ];
-    maintainers = with maintainers; [ Scrumplex ];
-  };
-}
diff --git a/pkgs/development/libraries/opencomposite/helper.nix b/pkgs/development/libraries/opencomposite/helper.nix
deleted file mode 100644
index f19f5e868139..000000000000
--- a/pkgs/development/libraries/opencomposite/helper.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ writeShellApplication
-
-, monado
-, opencomposite
-}:
-writeShellApplication {
-  name = "opencomposite-helper";
-  text = ''
-    # Tell Proton to use OpenComposite instead of OpenVR
-    export VR_OVERRIDE=${opencomposite}/lib/opencomposite
-    # Help OpenComposite find the OpenXR runtime
-    export XR_RUNTIME_JSON=${monado}/share/openxr/1/openxr_monado.json
-    # Tell Steam Pressure Vessel to allow access to Monado
-    export PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/monado_comp_ipc
-    exec "$@"
-  '';
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c42e6dad6209..bba96bca992c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6137,10 +6137,6 @@ with pkgs;
 
   opam-publish = callPackage ../development/tools/ocaml/opam-publish { };
 
-  opencomposite = callPackage ../development/libraries/opencomposite { };
-
-  opencomposite-helper = callPackage ../development/libraries/opencomposite/helper.nix { };
-
   osdlyrics = callPackage ../applications/audio/osdlyrics { };
 
   ossutil = callPackage ../tools/admin/ossutil { };
