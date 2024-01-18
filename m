From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rpicam-apps: init at 1.4.1
Date: Thu, 18 Jan 2024 15:19:14 +0000
Message-ID: <281803.patch.91ff7ddef5c5@nixpkgs.nixlore.dev>
In-Reply-To: <281803@nixpkgs.nixlore.dev>
References: <281803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281803/commits/91ff7ddef5c509c22c97fcd5967ca4315c08c641
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #231147
---
 .../applications/misc/rpicam-apps/default.nix | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/misc/rpicam-apps/default.nix

diff --git a/pkgs/applications/misc/rpicam-apps/default.nix b/pkgs/applications/misc/rpicam-apps/default.nix
new file mode 100644
index 000000000000..457672ce5f8f
--- /dev/null
+++ b/pkgs/applications/misc/rpicam-apps/default.nix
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
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rpicam-apps";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "rpicam-apps";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3NG2ZE/Ub3lTbfne0LCXuDgLGTPaAAADRdElEbZwvls=";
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
+    homepage = "https://github.com/raspberrypi/rpicam-apps";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ jpds ];
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0905cbad2961..2a0051b0f467 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32410,6 +32410,8 @@ with pkgs;
 
   pureref = callPackage ../applications/graphics/pureref { };
 
+  rpicam-apps = callPackage ../applications/misc/rpicam-apps/default.nix { };
+
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
     singularity
