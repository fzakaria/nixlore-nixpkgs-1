From: "Ruben de Schipper" <rubendeschipper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] c2000-cgt: init at 22.6.1.LTS
Date: Wed, 27 Nov 2024 21:18:14 +0000
Message-ID: <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
In-Reply-To: <359673@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673/commits/b1a3374533d2244244d62f7a4a6a7813e9cf96c3
X-GitHub-Login: teczito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://software-dl.ti.com/codegen/esd/cgt_public_sw/C2000/22.6.1.LTS/README.html
---
 pkgs/by-name/c2/c2000-cgt/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/c2/c2000-cgt/package.nix

diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
new file mode 100644
index 000000000000..d322b8d7a283
--- /dev/null
+++ b/pkgs/by-name/c2/c2000-cgt/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  buildFHSEnv,
+  fetchurl,
+}:
+
+let
+  fhs = buildFHSEnv {
+    name = "fhs-shell";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "c2000-cgt";
+  version = "22.6.1.LTS";
+
+  src = fetchurl {
+    url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-xqxJ05PLfM/${finalAttrs.version}/ti_cgt_c2000_${finalAttrs.version}_linux-x64_installer.bin";
+    hash = "sha256-h+exdlyD7Bj3LZTDVME8jHesInaUUUUmFiIKJR+rM9o=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p /build/
+    cp -a $src /build/installer.bin
+
+    chmod +x /build/installer.bin
+    ${fhs}/bin/fhs-shell -c '/build/installer.bin --mode unattended --prefix /build/ti'
+    mv /build/ti/ti-cgt-c2000_${finalAttrs.version} $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "C28x/CLA code generation tools (CGT) - compiler";
+    longDescription = ''
+      The TI C28x code generation tools (C2000-CGT) facilitate the development of applications
+      for TI C28x microcontroller platforms. The platforms include the Concerto (F28M3xx),
+      Piccolo (280xx), Delfino floating-point (283xx), and C28x fixed-point (2823x/280x/281x) device families.
+    '';
+    homepage = "https://www.ti.com/tool/C2000-CGT";
+    changelog = "https://software-dl.ti.com/codegen/esd/cgt_public_sw/C2000/${finalAttrs.version}/README.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ teczito ];
+    mainProgram = "cl2000";
+    platforms = [ "x86_64-linux" ];
+  };
+})
