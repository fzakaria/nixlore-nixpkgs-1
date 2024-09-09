From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchres: init at 2.2.1
Date: Mon, 09 Sep 2024 08:04:33 +0000
Message-ID: <340709.patch.dbd569f69a17@nixpkgs.nixlore.dev>
In-Reply-To: <340709@nixpkgs.nixlore.dev>
References: <340709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340709/commits/dbd569f69a1728497810f3cb46bb766cf333db32
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchres/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/sw/switchres/package.nix

diff --git a/pkgs/by-name/sw/switchres/package.nix b/pkgs/by-name/sw/switchres/package.nix
new file mode 100644
index 000000000000..1c1818bc51c5
--- /dev/null
+++ b/pkgs/by-name/sw/switchres/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  lib,
+  pkg-config,
+  fetchFromGitHub,
+  xorg,
+  libdrm,
+  SDL2,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "switchres";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "antonioginer";
+    repo = "switchres";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-/21RcpumWYNBPck7gpH6krwC3Thz/rKDPgeJblN2BDA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    xorg.libXrandr
+    xorg.xorgproto
+    libdrm
+    SDL2
+  ];
+
+  patchPhase = ''
+    runHook preHook
+
+    substituteInPlace ./custom_video_xrandr.cpp \
+      --replace-fail libX11.so ${xorg.libX11}/lib/libX11.so \
+      --replace-fail libXrandr.so ${xorg.libXrandr}/lib/libXrandr.so
+
+    substituteInPlace ./custom_video_drmkms.cpp \
+      --replace-fail libdrm.so ${libdrm}/lib/libdrm.so \
+
+    runHook postHook
+  '';
+
+  env = {
+    PREFIX = "$(out)";
+  };
+
+  preInstall = ''
+    install -Dm755 switchres $out/bin/switchres
+  '';
+
+  meta = {
+    description = "Modeline generation engine for emulation";
+    homepage = "https://github.com/antonioginer/switchres";
+    changelog = "https://github.com/antonioginer/switchres/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "switchres";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.linux;
+  };
+})
