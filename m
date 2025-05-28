From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpeg2png: init at 1.02
Date: Wed, 28 May 2025 17:36:54 +0000
Message-ID: <411817.patch.09d623a34484@nixpkgs.nixlore.dev>
In-Reply-To: <411817@nixpkgs.nixlore.dev>
References: <411817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411817/commits/09d623a344849093668c03918192b72d17d6e6e3
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpeg2png/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/jp/jpeg2png/package.nix

diff --git a/pkgs/by-name/jp/jpeg2png/package.nix b/pkgs/by-name/jp/jpeg2png/package.nix
new file mode 100644
index 000000000000..c8290e71616e
--- /dev/null
+++ b/pkgs/by-name/jp/jpeg2png/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libjpeg,
+  libpng,
+  nix-update-script,
+  llvmPackages,
+  versionCheckHook,
+  zlib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jpeg2png";
+  version = "1.02";
+
+  src = fetchFromGitHub {
+    owner = "ThioJoe";
+    repo = "jpeg2png";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GTc2r9w87PUKQqhPPOD26smpqt6fIH4QyM14hmfYB1Q=";
+  };
+
+  postPatch = ''
+    ${lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+      substituteInPlace Makefile \
+        --replace-fail "CFLAGS+=-msse2 -mfpmath=sse" ""
+    ''}
+    ${lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+      substituteInPlace Makefile \
+        --replace-fail "LIBS += -ljpeg -lpng -lm -lz -lpsapi" "LIBS += -ljpeg -lpng -lm -lz"
+    ''}
+  '';
+
+  buildInputs = [
+    libjpeg
+    libpng
+    zlib
+  ] ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  makeFlags =
+    lib.optionals (!stdenv.hostPlatform.isx86_64) [
+      "SIMD=0"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isWindows [
+      "WINDOWS=1"
+    ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 --target-directory=$out/bin jpeg2png
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Silky smooth JPEG decoding";
+    homepage = "https://github.com/ThioJoe/jpeg2png";
+    changelog = "https://github.com/ThioJoe/jpeg2png/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jwillikers ];
+    mainProgram = "jpeg2png";
+  };
+})
