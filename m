From: "romner-set" <admin@cynosure.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialious-desktop: init at 1.6.23
Date: Fri, 06 Dec 2024 15:05:08 +0000
Message-ID: <362445.patch.5d3f4c2a9c8d@nixpkgs.nixlore.dev>
In-Reply-To: <362445@nixpkgs.nixlore.dev>
References: <362445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362445/commits/5d3f4c2a9c8dc58f8c52bced41f3c792852ca8ea
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/materialious-desktop/package.nix       | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ma/materialious-desktop/package.nix

diff --git a/pkgs/by-name/ma/materialious-desktop/package.nix b/pkgs/by-name/ma/materialious-desktop/package.nix
new file mode 100644
index 000000000000..5e34896b658d
--- /dev/null
+++ b/pkgs/by-name/ma/materialious-desktop/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+  nix-update-script,
+}:
+
+let
+  pname = "materialious-desktop";
+  version = "1.6.23";
+
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/Materialious/Materialious/${version}/branding/Materialious.png";
+    sha256 = "sha256-VmuBAfhpNO3UdhdEQ7cZV/FI8jJgg4mNyLvIY3slIoY=";
+  };
+
+  desktopItem = makeDesktopItem {
+    inherit icon;
+    name = pname;
+    exec = pname;
+    desktopName = "Materialious";
+    genericName = "Invidious Frontend";
+  };
+
+  dist =
+    {
+      aarch64-linux = {
+        arch = "arm64";
+        sha256 = "sha256-1qwJWrRJLdKAKTSDq7m0OWgQ3I1/aBJJwi1rW3TxhQM=";
+      };
+
+      x86_64-linux = {
+        arch = "x86_64";
+        sha256 = "sha256-2a75l7/aVkyi0NXkyGYZiRTKGvzQ9evk7hC+JTBgPZk=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+appimageTools.wrapType2 {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://github.com/Materialious/Materialious/releases/download/${version}/Materialious-${version}-linux-${dist.arch}.AppImage";
+    hash = dist.sha256;
+  };
+
+  extraInstallCommands = ''
+    mkdir "$out/share"
+    ln -s "${desktopItem}/share/applications" "$out/share/"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern material design desktop app for Invidious";
+    homepage = "https://materialio.us";
+    license = [ lib.licenses.agpl3Plus ];
+    maintainers = with lib.maintainers; [ romner-set ];
+    mainProgram = "materialious-desktop";
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
