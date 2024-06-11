From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trunk-recorder: init at 4.7.1
Date: Tue, 11 Jun 2024 23:01:06 +0000
Message-ID: <319157.patch.b4d7d9758f95@nixpkgs.nixlore.dev>
In-Reply-To: <319157@nixpkgs.nixlore.dev>
References: <319157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319157/commits/b4d7d9758f95652d8fa8c78c7c36fe9bed837d12
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-recorder/package.nix | 88 ++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/tr/trunk-recorder/package.nix

diff --git a/pkgs/by-name/tr/trunk-recorder/package.nix b/pkgs/by-name/tr/trunk-recorder/package.nix
new file mode 100644
index 000000000000..d9d871fb51e3
--- /dev/null
+++ b/pkgs/by-name/tr/trunk-recorder/package.nix
@@ -0,0 +1,88 @@
+{ lib
+, stdenv
+, fetchurl
+, readline
+, termcap
+, gnucap
+, callPackage
+, writeScript
+, fetchFromGitHub
+, cmake
+, pkg-config
+, makeWrapper
+, gnuradio
+, gnupg
+, libsndfile
+, fftw
+, cacert
+, gnuradioPackages
+, uhd
+, boost
+, curl
+, gmp
+, hackrf
+, orc
+, xorg
+, openssl
+, libusb1
+, git
+, spdlog
+, volk
+, sox
+, fdk-aac-encoder
+}:
+
+stdenv.mkDerivation rec {
+  pname = "trunk-recorder";
+  version = "4.7.1";
+  src = fetchFromGitHub {
+    owner = "robotastic";
+    repo = "trunk-recorder";
+    rev = "v${version}";
+    sha256 = "sha256-nL59+BAL5zKoAZs+i947Zzmj7U0UNsbmMCLnpTLaMQA=";
+  };
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+  cmakeFlags = [
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DSPDLOG_FMT_EXTERNAL=ON"
+  ];
+  buildInputs = [
+    gnuradio
+    gnupg
+    libsndfile
+    fftw
+    cacert
+    gnuradioPackages.osmosdr
+    uhd
+    boost
+    curl
+    gmp
+    hackrf
+    orc
+    xorg.libpthreadstubs
+    openssl
+    libusb1
+    git
+    spdlog
+    volk
+  ];
+  postInstall = ''
+    wrapProgram $out/bin/trunk-recorder \
+       --prefix PATH : ${lib.makeBinPath [ sox fdk-aac-encoder ]}
+  '';
+  meta = with lib; {
+    description = "Record calls on trunked and conventional radio systems";
+    longDescription = ''
+      Radio call recording supporting trunked P25 & SmartNet systems, conventional P25 & analog systems, and P25 Phase 1, P25 Phase 2 & analog voice channels'';
+    homepage = "https://github.com/robotastic/trunk-recorder";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ mcdonc ];
+    platforms = platforms.linux;
+    mainProgram = "trunk-recorder";
+  };
+
+}
