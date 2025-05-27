From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexigif: init at 2018.11a
Date: Tue, 27 May 2025 02:06:30 +0000
Message-ID: <411281.patch.e019f53192ac@nixpkgs.nixlore.dev>
In-Reply-To: <411281@nixpkgs.nixlore.dev>
References: <411281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411281/commits/e019f53192ac65b7d4ad09d8016ff2d179bcc52c
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexigif/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fl/flexigif/package.nix

diff --git a/pkgs/by-name/fl/flexigif/package.nix b/pkgs/by-name/fl/flexigif/package.nix
new file mode 100644
index 000000000000..83377f995e21
--- /dev/null
+++ b/pkgs/by-name/fl/flexigif/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  nix-update-script,
+  versionCheckHook,
+}:
+stdenv.mkDerivation {
+  pname = "flexigif";
+  version = "2018.11a";
+
+  src = fetchgit {
+    url = "https://create.stephan-brumme.com/flexigif-lossless-gif-lzw-optimization/git";
+    rev = "c5ab3e172a7825f2ee7cddb3e00bc7a1d4db44bb";
+    hash = "sha256-6tT7PsGy+Gx1EtiU/o/mpX25IIpcN97gIqhECuwq2a0=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "CXX = g++" "" \
+      --replace-fail "CXXFLAGS +=-static" ""
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 --target-directory=$out/bin flexiGIF
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/flexiGIF";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Shrinks GIF files by optimizing their compression scheme";
+    homepage = "https://create.stephan-brumme.com/flexigif-lossless-gif-lzw-optimization/";
+    license = lib.licenses.zlib;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jwillikers ];
+    mainProgram = "flexiGIF";
+  };
+}
