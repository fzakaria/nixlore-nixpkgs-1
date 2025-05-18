From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mp3splt: drop
Date: Sun, 18 May 2025 03:14:21 +0000
Message-ID: <408228.patch.3d9636a48ead@nixpkgs.nixlore.dev>
In-Reply-To: <408228@nixpkgs.nixlore.dev>
References: <408228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408228/commits/3d9636a48ead75566b311817f7ad7669e0c73f99
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp3splt/package.nix | 37 -----------------------------
 1 file changed, 37 deletions(-)
 delete mode 100644 pkgs/by-name/mp/mp3splt/package.nix

diff --git a/pkgs/by-name/mp/mp3splt/package.nix b/pkgs/by-name/mp/mp3splt/package.nix
deleted file mode 100644
index 5721630bef23..000000000000
--- a/pkgs/by-name/mp/mp3splt/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libmp3splt,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mp3splt";
-  version = "2.6.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "1aiv20gypb6r84qabz8gblk8vi42cg3x333vk2pi3fyqvl82phry";
-  };
-
-  configureFlags = [
-    "--enable-oggsplt-symlink"
-    "--enable-flacsplt-symlink"
-  ];
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libmp3splt ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = with lib; {
-    description = "Utility to split mp3, ogg vorbis and FLAC files without decoding";
-    homepage = "https://sourceforge.net/projects/mp3splt/";
-    license = licenses.gpl2;
-    maintainers = [ maintainers.bosu ];
-    platforms = platforms.unix;
-  };
-}
