From: "VnPower" <vnpower@loang.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crengine-ng: init at 0.9.12
Date: Sat, 26 Apr 2025 04:17:48 +0000
Message-ID: <401941.patch.dec30357b580@nixpkgs.nixlore.dev>
In-Reply-To: <401941@nixpkgs.nixlore.dev>
References: <401941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401941/commits/dec30357b5802dfe3ae18d6d1e8c5156a2bd564e
X-GitHub-Login: vntsuyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crengine-ng/package.nix | 58 +++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/cr/crengine-ng/package.nix

diff --git a/pkgs/by-name/cr/crengine-ng/package.nix b/pkgs/by-name/cr/crengine-ng/package.nix
new file mode 100644
index 000000000000..13746edacd89
--- /dev/null
+++ b/pkgs/by-name/cr/crengine-ng/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  fribidi,
+  libunibreak,
+  freetype,
+  fontconfig,
+  harfbuzz,
+  zlib,
+  zstd,
+  libpng,
+  libjpeg,
+  utf8proc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crengine-ng";
+  version = "0.9.12";
+
+  src = fetchFromGitLab {
+    owner = "coolreader-ng";
+    repo = "crengine-ng";
+    tag = finalAttrs.version;
+    hash = "sha256-sNExFNnUKfl+4VCWeqK/Pt2Qy6DtYn7GYnwz5hHkjZw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    fribidi
+    libunibreak
+    freetype
+    fontconfig
+    harfbuzz
+    zlib
+    zstd
+    libpng
+    libjpeg
+    utf8proc
+  ];
+
+  postPatch = ''
+    substituteInPlace crengine/crengine-ng.pc.cmake \
+      --replace-fail '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
+  '';
+
+  meta = {
+    homepage = "https://gitlab.com/coolreader-ng/crengine-ng";
+    description = "Cross-platform library designed to implement text viewers and e-book readers";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ vnpower ];
+  };
+})
