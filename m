From: "Alexander Tomokhov" <alexoundos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csmash: init at 0.6.6
Date: Mon, 20 Nov 2023 03:15:07 +0000
Message-ID: <268627.patch.248de7d44d2c@nixpkgs.nixlore.dev>
In-Reply-To: <268627@nixpkgs.nixlore.dev>
References: <268627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268627/commits/248de7d44d2c5251a697fc0c16f71ba813847024
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csmash/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/cs/csmash/package.nix

diff --git a/pkgs/by-name/cs/csmash/package.nix b/pkgs/by-name/cs/csmash/package.nix
new file mode 100644
index 000000000000..c327c664724c
--- /dev/null
+++ b/pkgs/by-name/cs/csmash/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, SDL
+, SDL_image
+, SDL_mixer
+, fetchpatch
+, fetchurl
+, gtk2
+, libintl
+, pkg-config
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csmash";
+  version = "0.6.6";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/cannonsmash/csmash-${finalAttrs.version}.tar.gz";
+    hash = "sha256-G+CyfaxGuokblVv48SIVG66m7gWzwpYWoJQjJQz9nT0=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL
+    SDL_image
+    SDL_mixer
+    gtk2
+    libintl
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://ftp5.gwdg.de/pub/linux/gentoo/gentoo-portage/games-simulation/cannonsmash/files/cannonsmash-${finalAttrs.version}-gcc41.patch";
+      hash = "sha256-3bG6LxcFf3LWIEN/38ckgZkAlGT64nail64Oy+Q7gfM=";
+    })
+    (fetchpatch {
+      url = "https://ftp5.gwdg.de/pub/linux/gentoo/gentoo-portage/games-simulation/cannonsmash/files/cannonsmash-${finalAttrs.version}-sizeof-cast.patch";
+      hash = "sha256-QZW05SLw+3Ly0wgAtfJKV6CnlHqK0k2roDjjA6ayxI4=";
+    })
+  ];
+
+  # otherwise it doesn't compile
+  hardeningDisable = [ "format" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Cannon Smash - a 3D table tennis game (works on X11)";
+    homepage = "https://cannonsmash.sourceforge.net";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ alexoundos ];
+    platforms = platforms.linux;
+  };
+})
