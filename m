From: "allusive-dev" <jasper@allusive.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] compfy: init at 1.7.0
Date: Fri, 17 Nov 2023 05:59:49 +0000
Message-ID: <268039.patch.bc7881f0202f@nixpkgs.nixlore.dev>
In-Reply-To: <268039@nixpkgs.nixlore.dev>
References: <268039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268039/commits/bc7881f0202fea6999d431247ffca733e6f529e4
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compfy/package.nix | 93 ++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/co/compfy/package.nix

diff --git a/pkgs/by-name/co/compfy/package.nix b/pkgs/by-name/co/compfy/package.nix
new file mode 100644
index 000000000000..15f6ac54e03b
--- /dev/null
+++ b/pkgs/by-name/co/compfy/package.nix
@@ -0,0 +1,93 @@
+{ dbus
+, docbook_xml_dtd_45
+, docbook_xsl
+, fetchFromGitHub
+, lib
+, libconfig
+, libdrm
+, libev
+, libGL
+, libX11
+, libxcb
+, libxdg_basedir
+, libXext
+, libXinerama
+, libxml2
+, libxslt
+, makeWrapper
+, meson
+, ninja
+, pcre2
+, pixman
+, pkg-config
+, stdenv
+, uthash
+, xcbutilimage
+, xcbutilrenderutil
+, xorgproto
+, xwininfo
+, withDebug ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "compfy";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "allusive-dev";
+    repo = "compfy";
+    rev = "1.7.0";
+    hash = "sha256-tuM+nT2dp3L5QIMZcO/W6tmDLSDt1IQposzrS5NzYpw=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    docbook_xml_dtd_45
+    docbook_xsl
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+    uthash
+  ];
+
+  buildInputs = [
+    dbus
+    libconfig
+    libdrm
+    libev
+    libGL
+    libX11
+    libxcb
+    libxdg_basedir
+    libXext
+    libXinerama
+    libxml2
+    libxslt
+    pcre2
+    pixman
+    xcbutilimage
+    xcbutilrenderutil
+    xorgproto
+  ];
+
+  mesonBuildType = if withDebug then "debugoptimized" else "release";
+  dontStrip = withDebug;
+
+  mesonFlags = [
+    "-Dwith_docs=true"
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  postInstall = '''';
+
+  meta = with lib; {
+    description = "A Linux Compositor for X11. Based on Picom. Providing Animations and More";
+    license = with lib.licenses; [ mit mpl20 ];
+    homepage = "https://github.com/allusive-dev/compfy";
+    maintainers = with maintainers; [ allusive iogamaster ];
+    platforms = platforms.linux;
+    mainProgram = "compfy";
+  };
+}
