From: "ash" <ash@sorrel.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qobuz: init
Date: Fri, 24 May 2024 22:41:25 +0000
Message-ID: <314416.patch.ff9b226005e8@nixpkgs.nixlore.dev>
In-Reply-To: <314416@nixpkgs.nixlore.dev>
References: <314416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314416/commits/ff9b226005e8101e6e22fa2a564d62c930e34d32
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qobuz/package.nix | 67 +++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/qo/qobuz/package.nix

diff --git a/pkgs/by-name/qo/qobuz/package.nix b/pkgs/by-name/qo/qobuz/package.nix
new file mode 100644
index 000000000000..b2d71f141b90
--- /dev/null
+++ b/pkgs/by-name/qo/qobuz/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, at-spi2-atk
+, autoPatchelfHook
+, cairo
+, dpkg
+, gdk-pixbuf
+, glib
+, gtk3
+, makeWrapper
+, pango
+, requireFile
+, stdenv
+, xdg-user-dirs
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qobuz";
+  version = "1.0.32"; # see usr/share/qobuz_downloader/data/flutter_assets/version.json
+
+  src = requireFile {
+    name = "qobuz_downloader.deb";
+    url = "https://drive.google.com/file/d/1qsKOudlxwhLYxDVHqT17YDwcikoErrmj/view";
+    sha256 = "098ywxydszhbimp6hxdr3rcqp9wsbrpvlzczx2xxdjflfcmlqsk4";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    at-spi2-atk
+    cairo
+    gdk-pixbuf
+    glib
+    gtk3
+    pango
+  ];
+
+  unpackCmd = "${dpkg}/bin/dpkg-deb -x $curSrc source";
+
+  postPatch = ''
+    sed -i s@Exec=qobuz_downloader@Exec=$out/bin/qobuz_downloader@ usr/share/applications/qobuz_downloader.desktop
+    rm usr/share/qobuz_downloader/data/flutter_assets/assets/tools/{ffmpeg.exe,id3-tag-cli,id3-tag-cli.exe}
+    # TODO: unvendor ffmpeg/id3-tags-cli
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r usr/* $out
+  '';
+
+  preFixup = ''
+    makeWrapper $out/share/qobuz_downloader/qobuz_downloader $out/bin/qobuz_downloader \
+      --suffix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
+  '';
+
+  meta = with lib; {
+    description = "";
+    downloadPage = "https://www.qobuz.com/gb-en/discover/apps-partners";
+    license = with licenses; [ unfree ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ sersorrel ];
+    mainProgram = "qobuz_downloader";
+    platforms = [ "x86_64-linux" ];
+  };
+}
