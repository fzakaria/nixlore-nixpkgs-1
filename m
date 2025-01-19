From: "Daniel Florescu" <daniel@0chaos.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-xtensa-lx106-embedded-8: init
Date: Sun, 19 Jan 2025 23:04:39 +0000
Message-ID: <375185.patch.7be605ae84b3@nixpkgs.nixlore.dev>
In-Reply-To: <375185@nixpkgs.nixlore.dev>
References: <375185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375185/commits/7be605ae84b384a32cf9ea807e133f4a6a9be7af
X-GitHub-Login: dko1905
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gcc-xtensa-lx106-embedded-8/package.nix   | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix

diff --git a/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
new file mode 100644
index 000000000000..ed8bc17021fe
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-xtensa-lx106-embedded-8/package.nix
@@ -0,0 +1,47 @@
+{ lib, stdenv, fetchurl, }:
+
+stdenv.mkDerivation rec {
+  pname = "gcc-xtensa-lx106";
+  version = "2020r3";
+
+  suffix = {
+    x86_64-linux = "linux-amd64";
+    x86_64-darwin = "mac";
+    i686-linux = "linux-i686";
+  }.${stdenv.hostPlatform.system} or (throw
+    "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url =
+      "https://dl.espressif.com/dl/xtensa-lx106-elf-gcc8_4_0-esp-${version}-${suffix}.tar.gz";
+    hash = {
+      x86_64-linux = "sha256-ChgEteIjHG24tyr2vCoPmltplM+6KZVtQSZREJ8T/n4=";
+      x86_64-darwin = "sha256-eCPF/fPOorWIzwxb2WJ3SrYKMLjZwZrgBWoO82l1N9s=";
+      i686-linux = "sha256-yNzn6OtYwf304DunTrgJToA6C1uK1qnVcSFvYOtyyzY=";
+    }.${stdenv.hostPlatform.system} or (throw
+      "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    cp -r . $out
+    find $out -type f | while read f; do
+      patchelf "$f" > /dev/null 2>&1 || continue
+      patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) "$f" || true
+      patchelf --set-rpath ${
+        lib.makeLibraryPath [ "$out" stdenv.cc.cc ]
+      } "$f" || true
+    done
+  '';
+
+  meta = with lib; {
+    description = "Pre-built GNU toolchain for ESP8266 processors";
+    homepage =
+      "https://docs.espressif.com/projects/esp8266-rtos-sdk/en/latest/get-started/linux-setup.html";
+    license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "i686-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
