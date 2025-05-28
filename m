From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgdataopt: init at 0-unstable-2023-04-18
Date: Wed, 28 May 2025 17:05:25 +0000
Message-ID: <411804.patch.336fdf317839@nixpkgs.nixlore.dev>
In-Reply-To: <411804@nixpkgs.nixlore.dev>
References: <411804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411804/commits/336fdf3178399a335e70b9686b32d56a3c278ac4
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgdataopt/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/im/imgdataopt/package.nix

diff --git a/pkgs/by-name/im/imgdataopt/package.nix b/pkgs/by-name/im/imgdataopt/package.nix
new file mode 100644
index 000000000000..825bd22318f3
--- /dev/null
+++ b/pkgs/by-name/im/imgdataopt/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  zlib,
+}:
+stdenv.mkDerivation {
+  pname = "imgdataopt";
+  version = "0-unstable-2023-04-18";
+
+  src = fetchFromGitHub {
+    owner = "pts";
+    repo = "imgdataopt";
+    rev = "5906ee33826d090e470889b82fdac8f1a0e7c673";
+    hash = "sha256-Fd2mQLVzx2PdWlPFDCTz4PsBPgMbB8X7DkCvGKoCMwc=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "CC = gcc" ""
+  '';
+
+  buildInputs = [ zlib ];
+
+  makeFlags = [ "imgdataopt.lz" ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 imgdataopt.lz $out/bin/imgdataopt
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "Command-line tool that converts PNG and PNM raster (bitmap) image formats to each other, doing some lossless size optimizations";
+    homepage = "https://github.com/pts/imgdataopt";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jwillikers ];
+    mainProgram = "imgdataopt";
+  };
+}
