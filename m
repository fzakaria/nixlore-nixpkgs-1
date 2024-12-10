From: "Kek5chen" <kx@imkx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kasmvnc-xvnc: init at 1.3.3
Date: Tue, 10 Dec 2024 15:02:42 +0000
Message-ID: <363943.patch.890b6a4c2f3d@nixpkgs.nixlore.dev>
In-Reply-To: <363943@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943/commits/890b6a4c2f3df0af4ad2397a302f5fc9172abbe8
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kasmvnc-xvnc/package.nix | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ka/kasmvnc-xvnc/package.nix

diff --git a/pkgs/by-name/ka/kasmvnc-xvnc/package.nix b/pkgs/by-name/ka/kasmvnc-xvnc/package.nix
new file mode 100644
index 000000000000..d90a755a2f20
--- /dev/null
+++ b/pkgs/by-name/ka/kasmvnc-xvnc/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  xorgserver,
+  pkg-config,
+  pixman,
+  mesa,
+  autoreconfHook,
+  xorg-autoconf,
+  fontutil,
+  libtool,
+  libX11,
+  libGL,
+  libgcrypt,
+  xtrans,
+  libxkbfile,
+  libXfont2,
+  libXau,
+  libxcvt,
+  libpciaccess,
+  libepoxy,
+}:
+stdenv.mkDerivation rec {
+  pname = "kasmvnc-xvnc";
+  version = "1.3.3";
+  src = fetchFromGitHub {
+    owner = "kasmtech";
+    repo = "KasmVNC";
+    tag = "v${version}";
+    hash = "sha256-1eX6ulDjYjqaZ+VXbu0ogAPpuNHW88uOCfTqKm6Qkso=";
+  };
+
+  nativeBuildInputs = [
+    xorg-autoconf
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    fontutil
+    libtool
+    libX11
+    libGL
+    libgcrypt
+    xtrans
+    libxkbfile
+    libXfont2
+    libXau
+    libxcvt
+    libpciaccess
+    libepoxy
+    mesa
+    pixman
+  ];
+
+  xorgSource = xorgserver.src;
+
+  patchPhase = ''
+    cp -R ${src}/unix/xserver unix/
+    tar -xf ${xorgSource} -C unix/xserver --strip-components=1
+    cd unix/xserver/
+
+    # kasmvnc xvnc requires patches to be applied. Though newer versions do not seem to have / need patches?
+    # Once this properly runs, please re-check if this is needed.
+    #patch -p1 < ${src}/unix/xserver120.patch
+  '';
+
+  configureFlags = [
+    (lib.strings.enableFeature true "static")
+    (lib.strings.enableFeature true "xorg")
+  ];
+
+  makeFlags = [
+    "KASMVNC_SRCDIR=${src}"
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+  ];
+
+  strictDeps = true;
+}
+
