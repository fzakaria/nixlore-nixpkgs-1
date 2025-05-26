From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tif22pnm: init at 2014-01-09
Date: Mon, 26 May 2025 16:39:57 +0000
Message-ID: <411166.patch.d07311cf6d36@nixpkgs.nixlore.dev>
In-Reply-To: <411166@nixpkgs.nixlore.dev>
References: <411166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411166/commits/d07311cf6d36ef31c3b3ca1522c33c617410f718
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tif22pnm/package.nix | 60 ++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ti/tif22pnm/package.nix

diff --git a/pkgs/by-name/ti/tif22pnm/package.nix b/pkgs/by-name/ti/tif22pnm/package.nix
new file mode 100644
index 000000000000..f32cb144b3c3
--- /dev/null
+++ b/pkgs/by-name/ti/tif22pnm/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libjpeg,
+  libpng,
+  libtiff,
+  nix-update-script,
+  perl,
+  testers,
+  tif22pnm,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tif22pnm";
+  version = "2014-01-09";
+
+  src = fetchFromGitHub {
+    owner = "pts";
+    repo = "tif22pnm";
+    tag = finalAttrs.version;
+    hash = "sha256-mkr17kDxCZyL65ZZRV5fEen4lVtD9Zm804P7C1zqtE0=";
+  };
+
+  postPatch = ''
+    patchShebangs do.sh
+  '';
+
+  nativeBuildInputs = [ perl ];
+
+  buildInputs = [
+    libjpeg
+    libpng
+    libtiff
+    zlib
+  ];
+
+  preInstall = ''
+    mkdir --parents $out/bin
+  '';
+
+  NIX_LDFLAGS = "-lm";
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = tif22pnm;
+      version = "0.12";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "TIFF and PNG to PNM converter";
+    homepage = "https://github.com/pts/tif22pnm";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jwillikers ];
+    mainProgram = "tif22pnm";
+  };
+})
