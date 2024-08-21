From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] splash: init at 3.10.3
Date: Wed, 21 Aug 2024 09:21:58 +0000
Message-ID: <336295.patch.30fc5dbebd2a@nixpkgs.nixlore.dev>
In-Reply-To: <336295@nixpkgs.nixlore.dev>
References: <336295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336295/commits/30fc5dbebd2a42a28cf8716f396a5bdf57f78eac
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splash/package.nix | 56 ++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sp/splash/package.nix

diff --git a/pkgs/by-name/sp/splash/package.nix b/pkgs/by-name/sp/splash/package.nix
new file mode 100644
index 000000000000..39d22a88b9d4
--- /dev/null
+++ b/pkgs/by-name/sp/splash/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  giza,
+  hdf5,
+  cairo,
+  freetype,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "splash";
+  version = "3.10.3";
+
+  src = fetchFromGitHub {
+    owner = "danieljprice";
+    repo = "splash";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5ieJHUWZDGgsNj7U9tbdhtDIsN+wgbs03IxVd1xM+hw=";
+  };
+
+  nativeBuildInputs = [
+    gfortran
+  ];
+
+  buildInputs = [
+    giza
+    cairo
+    freetype
+    hdf5
+  ];
+  makeFlags = [
+    "SYSTEM=gfortran"
+    "GIZA_DIR=${giza}"
+    "PREFIX=${placeholder "out"}"
+  ];
+  # Upstream's simplistic makefile doesn't even `mkdir $(PREFIX)`, so we help
+  # it:
+  preInstall = ''
+    mkdir -p $out/bin
+  '';
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "An interactive visualisation and plotting tool using kernel interpolation, mainly used for Smoothed Particle Hydrodynamics simulations";
+    inherit (finalAttrs.src.meta) homepage;
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    platforms = lib.platforms.all;
+  };
+})
