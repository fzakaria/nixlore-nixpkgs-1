From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed: init at 1.5.7
Date: Tue, 25 Jun 2024 14:54:46 +0000
Message-ID: <322431.patch.522265e23713@nixpkgs.nixlore.dev>
In-Reply-To: <322431@nixpkgs.nixlore.dev>
References: <322431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322431/commits/522265e237139be0b4d74f55b716e4f57fd8f5b7
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix | 92 ++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/go/gopeed/package.nix

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
new file mode 100644
index 000000000000..87044998667b
--- /dev/null
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -0,0 +1,92 @@
+{ lib
+, fetchurl
+, stdenv
+, autoPatchelfHook
+, dpkg
+, makeWrapper
+, at-spi2-atk
+, cairo
+, gdk-pixbuf
+, glib
+, gtk3
+, harfbuzz
+, libayatana-appindicator
+, libayatana-indicator
+, libdbusmenu
+, pango
+, zenity
+}:
+stdenv.mkDerivation rec {
+  pname = "gopeed";
+  version = "1.5.7";
+
+  src = fetchurl {
+    url = "https://github.com/GopeedLab/gopeed/releases/download/v${version}/Gopeed-v${version}-linux-amd64.deb";
+    hash = "sha256-VIRxn+iHkJSzlX/RB4DsCHgB4+pGM3rJ2SE5ZAJwGwE=";
+  };
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    at-spi2-atk
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    harfbuzz
+    libayatana-appindicator
+    libayatana-indicator
+    libdbusmenu
+    pango
+    zenity
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+      dpkg-deb -x ${src} ./
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+
+    mv usr/* opt -t $out
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+    makeWrapper $out/opt/gopeed/gopeed $out/bin/gopeed \
+      --prefix PATH : ${lib.makeBinPath [ zenity ]}
+    runHook postFixup
+  '';
+
+  meta = {
+    homepage = "https://gopeed.com/";
+    description = "Modern download manager that supports all platforms, built with Golang and Flutter";
+    longDescription = ''
+      Gopeed (full name Go Speed), a high-speed download manager, supports (HTTP, BitTorrent, Magnet) protocol,
+      and supports all platforms. It is also a highly customizable that supports implementing more features through
+      integration with APIs or installation and development of extensions.
+    '';
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "gopeed";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
