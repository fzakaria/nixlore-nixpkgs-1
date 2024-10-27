From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] intel-vaapi-driver: Move to pkgs/by-name
Date: Sun, 27 Oct 2024 13:33:08 +0000
Message-ID: <351663.patch.b657bae709c8@nixpkgs.nixlore.dev>
In-Reply-To: <351663@nixpkgs.nixlore.dev>
References: <351663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351663/commits/b657bae709c80552f6fb343d2232bcea8d88dd6e
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/in/intel-vaapi-driver/package.nix | 89 +++++++++++++++++++
 .../libraries/intel-vaapi-driver/default.nix  | 89 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 89 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/in/intel-vaapi-driver/package.nix
 delete mode 100644 pkgs/development/libraries/intel-vaapi-driver/default.nix

diff --git a/pkgs/by-name/in/intel-vaapi-driver/package.nix b/pkgs/by-name/in/intel-vaapi-driver/package.nix
new file mode 100644
index 000000000000..19135ed2692e
--- /dev/null
+++ b/pkgs/by-name/in/intel-vaapi-driver/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  gnum4,
+  pkg-config,
+  python3,
+  wayland-scanner,
+  intel-gpu-tools,
+  libdrm,
+  libva,
+  libX11,
+  libGL,
+  wayland,
+  libXext,
+  enableHybridCodec ? false,
+  vaapi-intel-hybrid,
+  enableGui ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "intel-vaapi-driver";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "intel-vaapi-driver";
+    rev = version;
+    sha256 = "1cidki3av9wnkgwi7fklxbg3bh6kysf8w3fk2qadjr05a92mx3zp";
+  };
+
+  # Set the correct install path:
+  LIBVA_DRIVERS_PATH = "${placeholder "out"}/lib/dri";
+
+  postInstall = lib.optionalString enableHybridCodec ''
+    ln -s ${vaapi-intel-hybrid}/lib/dri/* $out/lib/dri/
+  '';
+
+  configureFlags = [
+    (lib.enableFeature enableGui "x11")
+    (lib.enableFeature enableGui "wayland")
+  ] ++ lib.optional enableHybridCodec "--enable-hybrid-codec";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gnum4
+    pkg-config
+    python3
+    wayland-scanner
+  ];
+
+  buildInputs =
+    [
+      intel-gpu-tools
+      libdrm
+      libva
+    ]
+    ++ lib.optionals enableGui [
+      libX11
+      libXext
+      libGL
+      wayland
+    ]
+    ++ lib.optional enableHybridCodec vaapi-intel-hybrid;
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://01.org/linuxmedia";
+    license = licenses.mit;
+    description = "VA-API user mode driver for Intel GEN Graphics family";
+    longDescription = ''
+      This VA-API video driver backend provides a bridge to the GEN GPUs through
+      the packaging of buffers and commands to be sent to the i915 driver for
+      exercising both hardware and shader functionality for video decode,
+      encode, and processing.
+      VA-API is an open-source library and API specification, which provides
+      access to graphics hardware acceleration capabilities for video
+      processing. It consists of a main library and driver-specific acceleration
+      backends for each supported hardware vendor.
+    '';
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/libraries/intel-vaapi-driver/default.nix b/pkgs/development/libraries/intel-vaapi-driver/default.nix
deleted file mode 100644
index 19135ed2692e..000000000000
--- a/pkgs/development/libraries/intel-vaapi-driver/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gnum4,
-  pkg-config,
-  python3,
-  wayland-scanner,
-  intel-gpu-tools,
-  libdrm,
-  libva,
-  libX11,
-  libGL,
-  wayland,
-  libXext,
-  enableHybridCodec ? false,
-  vaapi-intel-hybrid,
-  enableGui ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "intel-vaapi-driver";
-  version = "2.4.1";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "intel-vaapi-driver";
-    rev = version;
-    sha256 = "1cidki3av9wnkgwi7fklxbg3bh6kysf8w3fk2qadjr05a92mx3zp";
-  };
-
-  # Set the correct install path:
-  LIBVA_DRIVERS_PATH = "${placeholder "out"}/lib/dri";
-
-  postInstall = lib.optionalString enableHybridCodec ''
-    ln -s ${vaapi-intel-hybrid}/lib/dri/* $out/lib/dri/
-  '';
-
-  configureFlags = [
-    (lib.enableFeature enableGui "x11")
-    (lib.enableFeature enableGui "wayland")
-  ] ++ lib.optional enableHybridCodec "--enable-hybrid-codec";
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gnum4
-    pkg-config
-    python3
-    wayland-scanner
-  ];
-
-  buildInputs =
-    [
-      intel-gpu-tools
-      libdrm
-      libva
-    ]
-    ++ lib.optionals enableGui [
-      libX11
-      libXext
-      libGL
-      wayland
-    ]
-    ++ lib.optional enableHybridCodec vaapi-intel-hybrid;
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    homepage = "https://01.org/linuxmedia";
-    license = licenses.mit;
-    description = "VA-API user mode driver for Intel GEN Graphics family";
-    longDescription = ''
-      This VA-API video driver backend provides a bridge to the GEN GPUs through
-      the packaging of buffers and commands to be sent to the i915 driver for
-      exercising both hardware and shader functionality for video decode,
-      encode, and processing.
-      VA-API is an open-source library and API specification, which provides
-      access to graphics hardware acceleration capabilities for video
-      processing. It consists of a main library and driver-specific acceleration
-      backends for each supported hardware vendor.
-    '';
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ad27f060e63..ed277412c0a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23279,8 +23279,6 @@ with pkgs;
     stdenv = if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv;
   };
 
-  intel-vaapi-driver = callPackage ../development/libraries/intel-vaapi-driver { };
-
   vaapi-intel-hybrid = callPackage ../development/libraries/vaapi-intel-hybrid { };
 
   libva-vdpau-driver = callPackage ../development/libraries/libva-vdpau-driver { };
