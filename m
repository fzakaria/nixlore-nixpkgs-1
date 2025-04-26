From: "ch4og" <mitanick@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vban: init at unstable-2024-02-04
Date: Sat, 26 Apr 2025 13:27:11 +0000
Message-ID: <402026.patch.d7bb802949a1@nixpkgs.nixlore.dev>
In-Reply-To: <402026@nixpkgs.nixlore.dev>
References: <402026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402026/commits/d7bb802949a13b6fcf1c6874283c24d0fbe3dce6
X-GitHub-Login: ch4og
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vb/vban/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/vb/vban/package.nix

diff --git a/pkgs/by-name/vb/vban/package.nix b/pkgs/by-name/vb/vban/package.nix
new file mode 100644
index 000000000000..7d05b58b2d3c
--- /dev/null
+++ b/pkgs/by-name/vb/vban/package.nix
@@ -0,0 +1,48 @@
+{
+  config,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  libpulseaudio,
+  libjack2,
+  alsaSupport ? true,
+  pulseSupport ? config.pulseaudio or true,
+  jackSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vban";
+  version = "2024-02-04";
+
+  src = fetchFromGitHub {
+    owner = "KarolKozlowski";
+    repo = "vban";
+    rev = "c11b3c002086d06538a70e8d5877c2d4bcd5ae65";
+    sha256 = "sha256-KH8ykBO7DHWhQCssIxfIzzIwG1hVpkFPYbA3zZ4XTRs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional pulseSupport libpulseaudio
+  ++ lib.optional jackSupport libjack2;
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_ALSA" alsaSupport)
+    (lib.cmakeBool "WITH_PULSEAUDIO" pulseSupport)
+    (lib.cmakeBool "WITH_JACK" jackSupport)
+  ];
+
+  meta = {
+    description = "Linux command-line VBAN tools";
+    homepage = "https://github.com/KarolKozlowski/vban";
+    maintainers = with lib.maintainers; [ ch4og ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
