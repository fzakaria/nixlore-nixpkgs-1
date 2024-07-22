From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hildon-desktop: init at 2.2.194 (missing deps to build)
Date: Mon, 22 Jul 2024 22:26:29 +0000
Message-ID: <329261.patch.85f8e64b80d8@nixpkgs.nixlore.dev>
In-Reply-To: <329261@nixpkgs.nixlore.dev>
References: <329261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329261/commits/85f8e64b80d848779114f770280d7328d3b74264
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hildon-desktop/package.nix | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/hi/hildon-desktop/package.nix

diff --git a/pkgs/by-name/hi/hildon-desktop/package.nix b/pkgs/by-name/hi/hildon-desktop/package.nix
new file mode 100644
index 000000000000..fdae586a518d
--- /dev/null
+++ b/pkgs/by-name/hi/hildon-desktop/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  autoconf-archive,
+  automake,
+  pkg-config,
+  glib,
+  libtool,
+
+  gnome2,
+  dbus,
+  xorg,
+  libcanberra,
+  gnome-menus,
+  gdk-pixbuf-xlib,
+  libmatchbox
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hildon-desktop";
+  version = "2.2.194";
+
+  src = fetchFromGitHub {
+    owner = "maemo-leste";
+    repo = "hildon-desktop";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-86ilVylbRUnSkm2Ujm580g3IfTDlKvkNB2nq/6hCNHU=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    autoconf-archive
+    automake
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libtool
+    # clutter # dont match clutter-0.8
+    gnome2.GConf
+    dbus
+    libcanberra
+    gnome-menus
+    gdk-pixbuf-xlib
+    libmatchbox
+  ] ++ (with xorg; [
+    libX11
+    libXcomposite
+    libXft
+  ]);
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = {
+    maintainers = with lib.maintainers; [ simganificient ];
+    license = lib.licenses.gpl2;
+  };
+})
