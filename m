From: "Denis Kaynar" <kaynar.denis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remote-desktop-manager: init at 2023.3.1.4
Date: Sat, 30 Dec 2023 13:40:34 +0000
Message-ID: <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
In-Reply-To: <277724@nixpkgs.nixlore.dev>
References: <277724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277724/commits/f3fd8204d598b00782277edf2713c367a779b32f
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/remote-desktop-manager/default.nix | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/networking/remote/remote-desktop-manager/default.nix

diff --git a/pkgs/applications/networking/remote/remote-desktop-manager/default.nix b/pkgs/applications/networking/remote/remote-desktop-manager/default.nix
new file mode 100644
index 000000000000..de26d8bfc61c
--- /dev/null
+++ b/pkgs/applications/networking/remote/remote-desktop-manager/default.nix
@@ -0,0 +1,79 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, autoPatchelfHook
+, libXext
+, libxcrypt-legacy
+, libSM
+, cups
+, vte
+, kerberos
+, lttng-ust_2_12
+, webkitgtk
+, libsoup
+, icu
+, openssl
+, makeWrapper
+, gtk3-x11
+,
+}:
+let
+  pname = "remote-desktop-manager";
+  version = "2023.3.1.4";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://cdn.devolutions.net/download/Linux/RDM/${version}/RemoteDesktopManager_${version}_amd64.deb";
+    sha256 = "sha256-XTPDZP01j8PNmvMqynlRiaXOc0QX+ZSWtehQWc/X70Q=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libXext
+    libxcrypt-legacy
+    libSM
+    cups
+    vte
+    kerberos
+    lttng-ust_2_12
+    webkitgtk
+    libsoup
+    stdenv.cc.cc.lib
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    mkdir $out
+    cp -r bin usr $out
+
+    ln -s $out/usr/share $out/share
+  '';
+
+  postFixup = ''
+    wrapProgram $out/usr/lib/devolutions/RemoteDesktopManager/RemoteDesktopManager \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [icu gtk3-x11 openssl]};
+
+    substituteInPlace $out/bin/remotedesktopmanager $out/share/applications/remotedesktopmanager.desktop \
+      --replace /usr/lib $out/usr/lib \
+      --replace /usr/share $out/usr/share
+  '';
+
+  meta = with lib; {
+    homepage = "https://devolutions.net/remote-desktop-manager/";
+    description = "Remote Desktop Manager (RDM) centralizes all remote connections on a single platform that is securely shared between users and across the entire team";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "remotedesktopmanager";
+    maintainers = with maintainers; [ Dines97 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 655825cbd29c..3c0f23435815 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12775,6 +12775,8 @@ with pkgs;
 
   regpg = callPackage ../tools/security/regpg { };
 
+  remote-desktop-manager = callPackage ../applications/networking/remote/remote-desktop-manager { };
+
   remote-touchpad = callPackage ../tools/inputmethods/remote-touchpad { };
 
   remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
