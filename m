From: "Tarinaky" <tarinaky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] LycheeSlicer: init at 7.3.1
Date: Sun, 02 Feb 2025 15:08:35 +0000
Message-ID: <378845.patch.f7b90766f139@nixpkgs.nixlore.dev>
In-Reply-To: <378845@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845/commits/f7b90766f1397a4b4eb685e6ed08ec0001ac9b83
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/LycheeSlicer/package.nix | 54 ++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ly/LycheeSlicer/package.nix

diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
new file mode 100644
index 000000000000..044d22cff5df
--- /dev/null
+++ b/pkgs/by-name/ly/LycheeSlicer/package.nix
@@ -0,0 +1,54 @@
+{
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+  lib,
+  xorg,
+}:
+let
+  pname = "LycheeSlicer";
+  version = "7.3.1";
+
+  src = fetchurl {
+    url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
+    hash = "sha256-21ySVT2Un/WAWxvEAH5GfrumGbsSaeNVjaMsL9mYwsg=";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "Lychee Slicer";
+    genericName = "Resin Slicer";
+    comment = "All-in-one 3D slicer for Resin and Filament";
+    desktopName = "Lychee";
+    noDisplay = false;
+    exec = "lychee";
+    terminal = false;
+    mimeTypes = [ "model/stl" ];
+    categories = [ "Graphics" ];
+    keywords = [
+      "STL"
+      "Slicer"
+      "Printing"
+    ];
+  };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+  '';
+
+  buildInputs = [
+    xorg.libxshmfence
+  ];
+
+  meta = {
+    description = "All-in-one 3D slicer for resin and FDM printers";
+    homepage = "https://lychee.mango3d.io/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ tarinaky ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "lychee";
+  };
+}
