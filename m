From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wineditline: init at 2.206
Date: Mon, 08 Jan 2024 01:19:37 +0000
Message-ID: <279483.patch.eabae548c47e@nixpkgs.nixlore.dev>
In-Reply-To: <279483@nixpkgs.nixlore.dev>
References: <279483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279483/commits/eabae548c47e7412238c1fd4a0b2a1220c8aa946
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wineditline/package.nix | 64 +++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/wi/wineditline/package.nix

diff --git a/pkgs/by-name/wi/wineditline/package.nix b/pkgs/by-name/wi/wineditline/package.nix
new file mode 100644
index 000000000000..fe1781ed018b
--- /dev/null
+++ b/pkgs/by-name/wi/wineditline/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, fetchurl
+, fetchpatch
+, stdenv
+, cmake
+, dos2unix
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wineditline";
+  version = "2.206";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/mingweditline/wineditline-${version}.tar.bz2";
+    hash = "sha256-NzP1FEPb3jprvn0MbHY+beTGBclfBL1WnuP0RzyyG3E=";
+  };
+
+  prePatch = ''
+    find . -type f -exec dos2unix {} \;
+  '';
+
+  patches = [
+    (fetchpatch {
+      name = "001-fix-installing.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/9c315e395cab2fc7c9188ee8879f91a9dcec98e6/mingw-w64-wineditline/001-fix-installing.patch";
+      hash = "sha256-gh0KNhFYMqdkl9xtfqS25F5M5zYhAwpZhl+FEwn42zQ=";
+    })
+    (fetchpatch {
+      name = "002-fix-exports.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/a27ed41197add64cea95e521edbf86b27d78df7c/mingw-w64-wineditline/002-fix-exports.patch";
+      hash = "sha256-OOd5+96/LykDi1mJIOczpKUWOINAE8PMc/uFp9UM/9I=";
+    })
+    (fetchpatch {
+      name = "003-dont-link-with-def.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/29ed2670ffe210ee56f4ef1a6cabecaa43747d27/mingw-w64-wineditline/003-dont-link-with-def.patch";
+      hash = "sha256-GQd3JnWN53gM1o8/R9g1NRb9hk7eGQPVUoCh+z2+QI0=";
+    })
+    (fetchpatch {
+      name = "004-add-pkgconfig.patch";
+      url = "https://github.com/msys2/MINGW-packages/raw/6409528ef7f6fd9df8691bdcef8524420a4a5915/mingw-w64-wineditline/004-add-pkgconfig.patch";
+      hash = "sha256-PoEFsuWiCVApFw5BWjcXPInzMzcsjfEpJwRTV0LftPw=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/fn_complete.c \
+      --replace "Strsafe.h" "strsafe.h"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    dos2unix
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "An EditLine API implementation for the native Windows Console";
+    homepage = "https://sourceforge.net/projects/mingweditline/";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ wegank ];
+    platforms = platforms.windows;
+  };
+}
