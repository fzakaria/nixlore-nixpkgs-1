From: "008" <147173391+xeroxero8x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zen-specific: init at 1.0.1-a.19
Date: Sun, 17 Nov 2024 07:10:07 +0000
Message-ID: <356646.patch.ceda6202994b@nixpkgs.nixlore.dev>
In-Reply-To: <356646@nixpkgs.nixlore.dev>
References: <356646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356646/commits/ceda6202994b943e71c5d4dccd5676fc5df0708a
X-GitHub-Login: kmdtaufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zen-specific/package.nix | 45 ++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ze/zen-specific/package.nix

diff --git a/pkgs/by-name/ze/zen-specific/package.nix b/pkgs/by-name/ze/zen-specific/package.nix
new file mode 100644
index 000000000000..1a5d370f5101
--- /dev/null
+++ b/pkgs/by-name/ze/zen-specific/package.nix
@@ -0,0 +1,45 @@
+{
+  appimageTools,
+  lib,
+  fetchurl,
+  ...
+}:
+let
+  pname = "zen";
+  version = "1.0.1-a.19";
+
+  # Fetch the Zen Browser AppImage
+  src = fetchurl {
+    url = "https://github.com/zen-browser/desktop/releases/download/${version}/zen-specific.AppImage";
+    sha256 = "sha256-qAPZ4VyVmeZLRfL0kPHF75zyrSUFHKQUSUcpYKs3jk8=";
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
+    description = "Optimized Version of zen Browser for avx2 Supported CPU";
+    homepage = "https://zen-browser.app";
+    license = licenses.mpl20;
+    mainProgram = "zen";
+    maintainers = with maintainers; [ kmdtaufik ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
