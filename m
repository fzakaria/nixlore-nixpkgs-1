From: "Patrick Hofmann" <git@hfmnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Added zoho-mail package file
Date: Wed, 12 Feb 2025 08:10:33 +0000
Message-ID: <381390.patch.293ed5796850@nixpkgs.nixlore.dev>
In-Reply-To: <381390@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390/commits/293ed5796850b8c530fd1dfbccaa1d8c2b3e0d56
X-GitHub-Login: pahofmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoho-mail/package.nix

diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
new file mode 100644
index 000000000000..660398bf84a3
--- /dev/null
+++ b/pkgs/by-name/zo/zoho-mail/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, fetchurl
+, autoPatchelfHook
+, dpkg
+, ffmpeg-full
+, glib
+, gtk3
+, wrapGAppsHook
+, nss
+, xdg-utils
+, nspr
+, mesa
+, systemd
+, libglvnd
+, libGL
+, libGLU
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zoho-mail";
+  version = "1.6.5";
+
+  src = fetchurl {
+    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-installer-x64-v${version}.deb";
+    hash = "sha256-03jahxpn4lf7i8923v2wr3zahp7cw1s0l9ikivxbfxgighyabpa6";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
+
+  dontWrapGApps = true;
+
+  buildInputs = [
+    dpkg
+    ffmpeg-full
+    glib
+    gtk3
+    nss
+    xdg-utils
+    nspr
+    mesa
+    libglvnd
+    libGL
+    libGLU
+  ];
+
+  runtimeDependencies = buildInputs ++ [ systemd ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin/
+    dpkg -x $src $out/bin/
+    cd $out
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Zoho Mail Desktop Lite client";
+    homepage = "https://www.zoho.com/mail/desktop";
+    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ pahofmann ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
