From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yandex-ffmpeg-codecs: init 0.90.0
Date: Sat, 04 Jan 2025 13:08:46 +0000
Message-ID: <370847.patch.7ed25caf2047@nixpkgs.nixlore.dev>
In-Reply-To: <370847@nixpkgs.nixlore.dev>
References: <370847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370847/commits/7ed25caf2047b08a3b836487ffdd8d30afb5d1d9
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:
 - yandex-ffmpeg-codecs is init to:

    0.90.0

Change-Id: Idd26042b8905bbd23e30646e7b1b6660afc0d952
Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
---
 .../ya/yandex-ffmpeg-codecs/package.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix

diff --git a/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix b/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix
new file mode 100644
index 000000000000..ca69b8e96964
--- /dev/null
+++ b/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix
@@ -0,0 +1,46 @@
+{
+  unzip,
+  fetchurl,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yandex-ffmpeg-codecs";
+  version = "0.90.0";
+
+  src = fetchurl {
+    url = "https://github.com/nwjs-ffmpeg-prebuilt/nwjs-ffmpeg-prebuilt/releases/download/${version}/${version}-linux-x64.zip";
+    hash = "sha256-AAKV896AuOm9dMV98tkEdHIpdUOSBx1QKyPR01VpqSw=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  dontStrip = true;
+  stripDebugList = [ "." ];
+
+  unpackPhase = ''
+    mkdir $TMP/ffmpeg-codecs/ $out/lib/ -p
+    unzip -X -d $TMP/ffmpeg-codecs/ $src
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -vD $TMP/ffmpeg-codecs/libffmpeg.so $out/lib/libffmpeg.so
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Additional support for proprietary codecs for Yandex Browser";
+    homepage = "https://ffmpeg.org/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = [
+      licenses.lgpl21
+      licenses.gpl2
+    ];
+    maintainers = with maintainers; [ ionutnechita ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
