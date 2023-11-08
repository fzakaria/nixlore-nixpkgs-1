From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcamera-apps: init at 1.2.1
Date: Wed, 08 Nov 2023 08:52:39 +0000
Message-ID: <266226.patch.41e7bb2498dd@nixpkgs.nixlore.dev>
In-Reply-To: <266226@nixpkgs.nixlore.dev>
References: <266226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266226/commits/41e7bb2498dd8139524d15ca8f23d521e3a166cf
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #231147
---
 .../misc/libcamera-apps/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/misc/libcamera-apps/default.nix

diff --git a/pkgs/applications/misc/libcamera-apps/default.nix b/pkgs/applications/misc/libcamera-apps/default.nix
new file mode 100644
index 000000000000..db43afe9d6c1
--- /dev/null
+++ b/pkgs/applications/misc/libcamera-apps/default.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, fetchFromGitHub
+, lib
+, meson
+, ninja
+, pkg-config
+, boost
+, ffmpeg
+, libcamera
+, libdrm
+, libexif
+, libjpeg
+, libpng
+, libtiff
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcamera-apps";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-IRHCM8RpszSDH44Ztkf0J1LUwvX8D3qxQ/4KLiL/fn0=";
+  };
+
+  buildInputs = [
+    boost
+    ffmpeg
+    libcamera
+    libdrm
+    libexif
+    libjpeg
+    libpng
+    libtiff
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  # Meson is no longer able to pick up Boost automatically.
+  # https://github.com/NixOS/nixpkgs/issues/86131
+  BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
+  BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
+
+  meta = with lib; {
+    description = "Small suite of libcamera-based apps that aim to copy the functionality of the existing 'raspicam' apps.";
+    homepage = "https://github.com/raspberrypi/libcamera-apps";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ jpds ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c03327c9de0a..f0aef988ba3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32475,6 +32475,8 @@ with pkgs;
 
   levant = callPackage ../applications/networking/cluster/levant { };
 
+  libcamera-apps = callPackage ../applications/misc/libcamera-apps/default.nix { };
+
   lwm = callPackage ../applications/window-managers/lwm { };
 
   marker = callPackage ../applications/editors/marker { };
