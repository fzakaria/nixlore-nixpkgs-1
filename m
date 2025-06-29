From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: init at 1.4.21
Date: Sun, 29 Jun 2025 00:10:20 +0000
Message-ID: <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888/commits/7dee852c0058312ff6b0596729e8bc6011f69069
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m1/m1n1/package.nix | 82 ++++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/m1/m1n1/package.nix

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
new file mode 100644
index 000000000000..229f6522cbbd
--- /dev/null
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  imagemagick,
+  source-code-pro,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "m1n1";
+  version = "1.4.21";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "m1n1";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0ZnDexY/Sf2TJFfUv/YelCctFJVENffWqBU0r0azD0M=";
+  };
+
+  nativeBuildInputs = [
+    imagemagick
+  ];
+
+  postConfigure = ''
+    patchShebangs --build font/makefont.sh
+    FONT_PATH=${source-code-pro}/share/fonts/opentype/SourceCodePro-Bold.otf
+    rm font/{SourceCodePro-Bold.ttf,font.bin,font_retina.bin}
+    ./font/makefont.sh 8 16 12 $FONT_PATH font/font.bin
+    ./font/makefont.sh 16 32 25 $FONT_PATH font/font_retina.bin
+  '';
+
+  makeFlags = [
+    "ARCH=${stdenv.cc.targetPrefix}"
+    "RELEASE=1"
+  ];
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 build/m1n1.bin -t $out/lib/m1n1/
+
+    install -Dm644 3rdparty_licenses/LICENSE.* -t $out/share/doc/m1n1/licenses/
+    install -Dm644 LICENSE -t $out/share/doc/m1n1/licenses/
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Bootloader to bridge the Apple (XNU) boot to Linux boot";
+    homepage = "https://github.com/AsahiLinux/m1n1";
+    changelog = "https://github.com/AsahiLinux/m1n1/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      # m1n1 embeds several libraries, all of which cannot be
+      # unvendored easily.
+
+      # m1n1, minlzma, musl-libc
+      mit
+      # libfdt: dual BSD2 and GPL-2-or-later
+      # tinf: zlib
+      # arm-trusted-firmware: BSD3
+      # dlmalloc: CC0
+      # PDCLib: CC0
+      # Source Code Pro: OFL1.1
+      # dwc3: BSD3 and GPL-2-or-later
+      cc0
+      ofl
+      zlib
+      bsd2
+      gpl2Plus
+      bsd3
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ normalcea ];
+    platforms = lib.platforms.aarch64;
+  };
+})
