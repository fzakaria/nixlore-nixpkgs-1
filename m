From: "liv" <shadows@with.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easyroam-connect-desktop: init
Date: Tue, 15 Oct 2024 12:48:58 +0000
Message-ID: <348785.patch.606b3a8c1d11@nixpkgs.nixlore.dev>
In-Reply-To: <348785@nixpkgs.nixlore.dev>
References: <348785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348785/commits/606b3a8c1d11b8e3d29a548736baf3cbc4166683
X-GitHub-Login: manyinsects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ea/easyroam-connect-desktop/package.nix   | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ea/easyroam-connect-desktop/package.nix

diff --git a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
new file mode 100644
index 000000000000..3befba9a5211
--- /dev/null
+++ b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
@@ -0,0 +1,78 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  glib,
+  gtk3,
+  pango,
+  cairo,
+  harfbuzz,
+  networkmanager,
+  libsecret,
+  libsoup_3,
+  webkitgtk_4_1,
+  glib-networking,
+  wrapGAppsHook3,
+}:
+stdenv.mkDerivation rec {
+  pname = "easyroam-connect-desktop";
+  version = "1.3.5";
+
+  src = fetchurl {
+    url = "http://packages.easyroam.de/repos/easyroam-desktop/pool/main/e/easyroam-desktop/easyroam_connect_desktop-${version}+${version}-linux.deb";
+    hash = "sha256-TRzEPPjsD1+eSuElvbTV4HJFfwfS+EH+r/OhdMP8KG0=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    pango
+    cairo
+    harfbuzz
+    libsecret
+    networkmanager
+    webkitgtk_4_1
+    libsoup_3
+    glib-networking
+  ];
+
+  unpackPhase = ''
+    ar p $src data.tar.xz | tar xJ
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/share $out/share
+
+    mkdir -p $out/bin
+    ln -s $out/share/easyroam_connect_desktop/easyroam_connect_desktop $out/bin/easyroam_connect_desktop
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Manage and install your easyroam WiFi profiles";
+    mainProgram = "easyroam_connect_desktop";
+    longDescription = ''
+      Using this software you can easily connect your device to eduroam® by simply logging in with your DFN-AAI account.
+    '';
+    homepage = "https://easyroam.de";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      shadows_withal
+      MarchCraft
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
