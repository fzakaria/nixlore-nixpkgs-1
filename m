From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: init at 0.8.64
Date: Mon, 21 Oct 2024 23:18:29 +0000
Message-ID: <350369.patch.7e0ff6d86f7e@nixpkgs.nixlore.dev>
In-Reply-To: <350369@nixpkgs.nixlore.dev>
References: <350369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350369/commits/7e0ff6d86f7ece892da30186e233b8557462c556
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flclash/package.nix | 79 +++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/fl/flclash/package.nix

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
new file mode 100644
index 000000000000..b83c2b06f836
--- /dev/null
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  autoPatchelfHook,
+  dpkg,
+  makeWrapper,
+  gtk3,
+  pango,
+  harfbuzz,
+  cairo,
+  atk,
+  glib,
+  gdk-pixbuf,
+  keybinder3,
+  libayatana-appindicator,
+  libdbusmenu,
+}:
+let
+  version = "0.8.64";
+  src = fetchurl {
+    url = "https://github.com/chen08209/FlClash/releases/download/v${version}/FlClash-${version}-linux-amd64.deb";
+    hash = "sha256-hr7tZVcQvqSmKkkrodAsFVEUAduHjDMB9+OGgNZNlBs=";
+  };
+in
+stdenv.mkDerivation {
+  inherit version src;
+  pname = "flclash";
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    dpkg
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -R $src .
+  '';
+
+  buildInputs = [
+    gtk3
+    pango
+    harfbuzz
+    cairo
+    atk
+    glib
+    gdk-pixbuf
+    keybinder3
+    libayatana-appindicator
+    libdbusmenu
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/
+    cp -a ./usr/share/FlClash/ $out/app/
+    cp -a ./usr/share/applications/ $out/share/applications/
+    cp -a ./usr/share/icons/ $out/share/icons/
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    mkdir -p $out/bin/
+    makeWrapper $out/app/FlClash $out/bin/FlClash \
+      --prefix LD_LIBRARY_PATH : "$out/app/lib"
+  '';
+
+  meta = {
+    description = "Multi-platform proxy client based on ClashMeta,simple and easy to use, open-source and ad-free";
+    homepage = "https://github.com/chen08209/FlClash";
+    mainProgram = "FlClash";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ aucub ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
