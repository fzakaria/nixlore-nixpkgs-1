From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] capypdf: init at 0.14.0
Date: Sun, 05 Jan 2025 14:48:33 +0000
Message-ID: <371146.patch.990a2f8694c9@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/990a2f8694c9f32b9b3b7e67150693077628bf41
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capypdf/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ca/capypdf/package.nix

diff --git a/pkgs/by-name/ca/capypdf/package.nix b/pkgs/by-name/ca/capypdf/package.nix
new file mode 100644
index 000000000000..1d4f47af8d9d
--- /dev/null
+++ b/pkgs/by-name/ca/capypdf/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  freetype,
+  lcms2,
+  libjpeg,
+  libpng,
+  libtiff,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "capypdf";
+  version = "0.14.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "jpakkane";
+    repo = "capypdf";
+    rev = finalAttrs.version;
+    hash = "sha256-izc5EReAeDpR4Urktii5kJIZai69ga4QweSbwzuLNxc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    freetype
+    lcms2
+    libpng
+    libjpeg
+    libtiff
+    zlib
+  ];
+
+  meta = {
+    description = "Fully color managed PDF generation library";
+    homepage = "https://github.com/jpakkane/capypdf";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jtojnar ];
+    mainProgram = "capypdf";
+    platforms = lib.platforms.all;
+  };
+})
