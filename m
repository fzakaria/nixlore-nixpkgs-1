From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: init at 7.3.1
Date: Mon, 24 Mar 2025 23:42:40 +0000
Message-ID: <392910.patch.aace846edd37@nixpkgs.nixlore.dev>
In-Reply-To: <392910@nixpkgs.nixlore.dev>
References: <392910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392910/commits/aace846edd3774f52e31c197715f697d8ed8f5d9
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ly/lycheeslicer/package.nix

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
new file mode 100644
index 000000000000..eda5b512ce92
--- /dev/null
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchurl,
+  libxshmfence,
+  appimageTools,
+}:
+let
+  pname = "lycheeslicer";
+  version = "7.3.1";
+  src = fetchurl {
+    hash = "sha256-21ySVT2Un/WAWxvEAH5GfrumGbsSaeNVjaMsL9mYwsg=";
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
+  };
+  appimageContents = appimageTools.extract {
+    inherit pname src version;
+  };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+  extraPkgs = pkgs: [ libxshmfence ];
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/lycheeslicer.desktop \
+      $out/share/applications/lycheeslicer.desktop
+    substituteInPlace $out/share/applications/lycheeslicer.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/lycheeslicer.png \
+      $out/share/icons/hicolor/512x512/apps/lycheeslicer.png
+    substituteInPlace $out/share/applications/lycheeslicer.desktop \
+      --replace-fail 'Icon=lycheeslicer' "Icon=$out/share/icons/hicolor/512x512/apps/lycheeslicer.png"
+  '';
+
+  meta = {
+    description = "Bring your 3D models to life easily with our all-in-one slicer.";
+    longDescription = ''
+      Turn your 3D ideas into reality quickly and effortlessly with Lychee. Forget complex interfaces - Lychee simplifies
+      the printing process and makes 3D printing accessible to everyone by offering the most innovative and user-friendly solutions.
+    '';
+    license = lib.licenses.unfree;
+    homepage = "https://www.mango3d.io/";
+    downloadPage = "https://www.mango3d.io/download-lychee-slicer";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ ShyAssassin ];
+    platforms = lib.platforms.linux;
+  };
+}
