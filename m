From: "008" <147173391+xeroxero8x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zen: init at 1.0.1-a.19
Date: Sun, 17 Nov 2024 07:10:06 +0000
Message-ID: <356646.patch.41ae1d73cfb2@nixpkgs.nixlore.dev>
In-Reply-To: <356646@nixpkgs.nixlore.dev>
References: <356646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356646/commits/41ae1d73cfb20d63e09d4a4b62ca4d897d0ed677
X-GitHub-Login: kmdtaufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zen/package.nix | 46 +++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ze/zen/package.nix

diff --git a/pkgs/by-name/ze/zen/package.nix b/pkgs/by-name/ze/zen/package.nix
new file mode 100644
index 000000000000..6e47a458835f
--- /dev/null
+++ b/pkgs/by-name/ze/zen/package.nix
@@ -0,0 +1,46 @@
+{
+  appimageTools,
+  lib,
+  pkgs,
+  fetchurl,
+  ...
+}:
+let
+  pname = "zen";
+  version = "1.0.1-a.19";
+
+  # Fetch the Zen Browser AppImage
+  src = fetchurl {
+    url = "https://github.com/zen-browser/desktop/releases/download/${version}/zen-generic.AppImage";
+    sha256 = "sha256-fubz5D1rKjapKbrIQ5yYuBnqn4ppvbJNgLh2Gmgl/hM=";
+  };
+
+  # Extract the contents of the AppImage
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  # Extra installation commands for placing the desktop entry and icon files
+  extraInstallCommands = ''
+    # Install the .desktop file to applications directory
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+
+    # Modify the .desktop file to point to the wrapped executable
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+
+    # Copy icons to the appropriate directory
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  # Metadata for the package
+  meta = with lib; {
+    description = "Zen is a privacy-focused browser that blocks trackers, ads, and other unwanted content while offering the best browsing experience!";
+    homepage = "https://zen-browser.app";
+    license = licenses.mpl20;
+    mainProgram = "zen";
+    maintainers = with maintainers; [ kmdtaufik ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
