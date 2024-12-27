From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capypdf: init at 0.14.0
Date: Fri, 27 Dec 2024 00:22:36 +0000
Message-ID: <368446.patch.f8a7fca83294@nixpkgs.nixlore.dev>
In-Reply-To: <368446@nixpkgs.nixlore.dev>
References: <368446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368446/commits/f8a7fca832948403453fe77e19d829257a5ba09b
X-GitHub-Login: jtojnar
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
