From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compfy: init at 1.7.2
Date: Sun, 31 Dec 2023 13:26:53 +0000
Message-ID: <277916.patch.92d7006b5ed3@nixpkgs.nixlore.dev>
In-Reply-To: <277916@nixpkgs.nixlore.dev>
References: <277916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277916/commits/92d7006b5ed3e97d3120760f9c5c774613113789
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/compfy/package.nix | 85 ++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/co/compfy/package.nix

diff --git a/pkgs/by-name/co/compfy/package.nix b/pkgs/by-name/co/compfy/package.nix
new file mode 100644
index 000000000000..0be730cdee0d
--- /dev/null
+++ b/pkgs/by-name/co/compfy/package.nix
@@ -0,0 +1,85 @@
+{ lib
+, stdenv
+, dbus
+, fetchFromGitHub
+, libGL
+, libX11
+, libXext
+, libXinerama
+, libconfig
+, libdrm
+, libev
+, libxcb
+, meson
+, ninja
+, pcre2
+, pixman
+, pkg-config
+, uthash
+, xcbutilimage
+, xcbutilrenderutil
+, xorgproto
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "compfy";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "allusive-dev";
+    repo = "compfy";
+    rev = finalAttrs.version;
+    hash = "sha256-7hvzwLEG5OpJzsrYa2AaIW8X0CPyOnTLxz+rgWteNYY=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+    libGL
+    libX11
+    libXext
+    libXinerama
+    libconfig
+    libdrm
+    libev
+    libxcb
+    pcre2
+    pixman
+    uthash
+    xcbutilimage
+    xcbutilrenderutil
+    xorgproto
+  ];
+
+  outputs = [ "out" "man" ];
+
+  strictDeps = true;
+
+  mesonFlags = [
+    (lib.mesonBool "vsync_drm" true)
+  ];
+
+  meta = {
+    homepage = "https://github.com/allusive-dev/compfy";
+    description = "A compositor for X11, based on Picom";
+    longDescription = ''
+      Compfy is a Compositor for the X11 platform on Linux. Compfy's main
+      purpose is to pretty up your graphical desktop environment by letting
+      users have features like transparency, background blurring, rounded
+      corners, animations and way more!
+
+      Compfy was made as an alternative to Picom, another popular X11
+      compositor. Compfy is based on Picom but provides more features and active
+      community support.
+    '';
+    license = with lib.licenses; [ mit cc0 mpl20 ];
+    mainProgram = "compfy";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
