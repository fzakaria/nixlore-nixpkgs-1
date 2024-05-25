From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readsb: init at 3.14.1641
Date: Sat, 25 May 2024 22:56:13 +0000
Message-ID: <314706.patch.b5248572c5e1@nixpkgs.nixlore.dev>
In-Reply-To: <314706@nixpkgs.nixlore.dev>
References: <314706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314706/commits/b5248572c5e168a079f211b9cfe3da418bbc4fce
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes packaging request #300833.

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/re/readsb/package.nix | 74 ++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/re/readsb/package.nix

diff --git a/pkgs/by-name/re/readsb/package.nix b/pkgs/by-name/re/readsb/package.nix
new file mode 100644
index 000000000000..639ce1eab515
--- /dev/null
+++ b/pkgs/by-name/re/readsb/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  ncurses,
+  rtl-sdr,
+  zlib,
+  zstd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "readsb";
+  version = "3.14.1641";
+
+  src = fetchFromGitHub {
+    owner = "wiedehopf";
+    repo = "readsb";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-viz/oADxdduan6W0FsetEqifR6fcyeoEZvEnoO/K5/g=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    ncurses
+    rtl-sdr
+    zlib
+    zstd
+  ];
+
+  # remove version string magic that utilizes git and current time
+  postPatch = ''
+    sed --in-place '/^READSB_VERSION :=/d' Makefile
+  '';
+
+  enableParallelBuilding = true;
+  makeFlags = [
+    # set something for version, we removed the original value in postPatch
+    "READSB_VERSION=${finalAttrs.version}"
+  ] ++ (lib.lists.optional (rtl-sdr != null) "RTLSDR=yes");
+
+  doCheck = true;
+  checkTarget = "cprtest";
+  # TODO there is a crctests target in Make, it describes how to compile ./crctests, but doesn't run
+  # it. Compilation also fails with:
+  #
+  # ld: /build/cc9NI2Fd.o: in function `malloc_or_exit':
+  # > /build/source/readsb.h:407:(.text+0xbad): undefined reference to `setExit'
+  #
+  # Comment this test in once this has been fixed upstream.
+  # postCheck = ''
+  #   make crctests && ./crctests
+  # '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir --parent -- $out/bin
+    mv readsb viewadsb $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "ADS-B decoder swiss knife";
+    homepage = "https://github.com/wiedehopf/readsb";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ wucke13 ];
+    platforms = lib.platforms.linux; # uses epoll, hence its linux only
+  };
+})
