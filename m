From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hyperhdr: init at 20.0.0.0
Date: Tue, 23 Apr 2024 16:28:06 +0000
Message-ID: <306321.patch.5f795986395e@nixpkgs.nixlore.dev>
In-Reply-To: <306321@nixpkgs.nixlore.dev>
References: <306321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306321/commits/5f795986395e82bd6eb6b9ab1adc4e1383ebd785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperhdr/package.nix | 69 ++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyperhdr/package.nix

diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
new file mode 100644
index 000000000000..1866e7212e1f
--- /dev/null
+++ b/pkgs/by-name/hy/hyperhdr/package.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, alsa-lib
+, flatbuffers
+, libjpeg_turbo
+, mbedtls
+, mdns
+, pipewire
+, qt6Packages
+, qmqtt
+, xz
+}:
+
+let
+  inherit (lib)
+    cmakeBool
+  ;
+in
+
+stdenv.mkDerivation rec {
+  pname = "hyperhdr";
+  version = "20.0.0.0";
+
+  src = fetchFromGitHub {
+    owner = "awawa-dev";
+    repo = "HyperHDR";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-agIWtDlMwjD0sGX2ntFwqROzUsl8tY3nRbmFvvOVh4o=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  cmakeFlags = [
+    "-DPLATFORM=linux"
+    (cmakeBool "USE_SYSTEM_MQTT_LIBS" true)
+    (cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
+    (cmakeBool "USE_SYSTEM_MBEDTLS_LIBS" true)
+  ];
+
+  buildInputs = [
+    alsa-lib
+    flatbuffers
+    libjpeg_turbo
+    mdns
+    mbedtls
+    pipewire
+    qmqtt
+    qt6Packages.qtbase
+    qt6Packages.qtserialport
+    xz
+  ];
+
+  meta = with lib; {
+    description = "Highly optimized open source ambient lighting implementation based on modern digital video and audio stream analysis for Windows, macOS and Linux (x86 and Raspberry Pi / ARM";
+    homepage = "https://github.com/awawa-dev/HyperHDR";
+    changelog = "https://github.com/awawa-dev/HyperHDR/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    mainProgram = "hyperhdr";
+    platforms = platforms.linux;
+  };
+}
