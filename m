From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srs: init at 5.0-r2
Date: Mon, 08 Apr 2024 16:21:12 +0000
Message-ID: <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
In-Reply-To: <302611@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611/commits/7cd9f4198c91f12ca6ae3d72ea113f5d713194c5
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srs/package.nix | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sr/srs/package.nix

diff --git a/pkgs/by-name/sr/srs/package.nix b/pkgs/by-name/sr/srs/package.nix
new file mode 100644
index 000000000000..24a5c6bc0acf
--- /dev/null
+++ b/pkgs/by-name/sr/srs/package.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, unzip
+, ffmpeg
+, perl
+, tcl
+, cmake
+, which
+, coreutils
+, autoconf
+, automake
+, makeWrapper
+}:
+stdenv.mkDerivation rec {
+  pname = "srs";
+  version = "5.0-r2";
+
+  src = fetchFromGitHub {
+    owner = "ossrs";
+    repo = "srs";
+    rev = "v${version}";
+    hash = "sha256-T4kmDKAkkC24Xsi3htGAW33Ir+NKKl2HYWyAfCmO6t0=";
+  } + "/trunk";
+
+  nativeBuildInputs = [ pkg-config ffmpeg perl unzip tcl cmake which autoconf automake makeWrapper];
+
+  dontUseCmakeConfigure = true;
+  enableParallelBuilding = true;
+
+  configureFlags = [] ++ lib.optionals stdenv.isLinux ["--generic-linux=on"];
+
+  prePatch = ''
+    substituteInPlace 3rdparty/openssl-1.1-fit/config \
+      --replace-fail '/usr/bin/env' '${coreutils}/bin/env'
+
+    substituteInPlace 3rdparty/srt-1-fit/configure \
+      --replace-fail '#!/usr/bin/tclsh' '#!${tcl}/bin/tclsh'
+      '';
+
+  postInstall = ''
+      makeWrapper $out/objs/srs $out/bin/srs
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ossrs/srs";
+    description = "A simple, high efficiency and realtime video server, supports RTMP, WebRTC, HLS, HTTP-FLV, SRT, MPEG-DASH and GB28181";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ rucadi ];
+    license = licenses.mit;
+    mainProgram = "srs";
+  };
+}
