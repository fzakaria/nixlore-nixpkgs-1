From: "Seraphim R. Pardee" <me@srp.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vpkedit: init at 4.4.2
Date: Thu, 20 Mar 2025 02:21:07 +0000
Message-ID: <391447.patch.6b68c2648f4c@nixpkgs.nixlore.dev>
In-Reply-To: <391447@nixpkgs.nixlore.dev>
References: <391447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391447/commits/6b68c2648f4ca5c2c3a5f46592643b90d56c00ce
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: add srp
---
 maintainers/maintainer-list.nix     |  7 ++++
 pkgs/by-name/vp/vpkedit/package.nix | 64 +++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/vp/vpkedit/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4f698b806660..7561de8a27f8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22633,6 +22633,13 @@
     github = "srounce";
     githubId = 60792;
   };
+  srp = {
+    name = "Seraphim Pardee";
+    email = "me@srp.life";
+    github = "SeraphimRP";
+    githubId = 8297347;
+
+  };
   srv6d = {
     name = "Marvin Vogt";
     github = "SRv6d";
diff --git a/pkgs/by-name/vp/vpkedit/package.nix b/pkgs/by-name/vp/vpkedit/package.nix
new file mode 100644
index 000000000000..487509758068
--- /dev/null
+++ b/pkgs/by-name/vp/vpkedit/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  xcb-util-cursor,
+  xcbutilkeysyms,
+  xcbutilwm,
+  gtkd,
+  openssl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vpkedit";
+  version = "4.4.2";
+
+  src = fetchurl {
+    url = "https://github.com/craftablescience/ppa/raw/refs/heads/main/debian/package-VPKEdit_${version}_amd64.deb";
+    hash = "sha256-Fs8h/teSdI2kQzA8xcLDGIFhbq8RC7Z5KOKaA+78Plc=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    xcb-util-cursor
+    xcbutilkeysyms
+    xcbutilwm
+    gtkd
+    openssl
+  ];
+
+  buildInputs = [ dpkg ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p $out
+    dpkg -x $src $out
+    cp -av $out/opt/vpkedit/* $out
+    rm -rf $out/opt
+    mv $out/usr/share $out/share
+    rm -rf $out/usr
+    substituteInPlace $out/share/applications/vpkedit.desktop \
+      --replace-fail "/opt/vpkedit/vpkedit" "vpkedit"
+    mkdir -p $out/share/licenses/vpkedit
+    mv $out/LICENSE $out/share/licenses/vpkedit/LICENSE
+
+    # Create symlink libxcb-cursor library
+    ln -s ${openssl.out}/lib/libcrypto.so.3 $out/libcrypto.so.3
+    ln -s ${openssl.out}/lib/libssl.so.3 $out/libssl.so.3
+    ln -s ${xcb-util-cursor.out}/lib/libxcb-cursor.so.0 $out/libxcb-cursor.so.0
+  '';
+
+  meta = with lib; {
+    description = "A CLI/GUI tool to create, read, and write several pack file formats.";
+    homepage = "https://github.com/craftablescience/VPKEdit";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ srp ];
+  };
+}
