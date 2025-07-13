From: "Ryan Trimble" <mrtrimble2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] polypane: init at 25.0.1
Date: Sun, 13 Jul 2025 22:09:47 +0000
Message-ID: <424933.patch.a36952922b9e@nixpkgs.nixlore.dev>
In-Reply-To: <424933@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933/commits/a36952922b9ea6d402b6a3bcf19568c8c3f88e8b
X-GitHub-Login: mrtrimble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-adds polypane browser after it was removed due to lack of maintenance.
Now packaged using pkgs/by-name.

https://polypane.app/
---
 pkgs/by-name/po/polypane/package.nix | 45 ++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |  1 -
 2 files changed, 45 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/po/polypane/package.nix

diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
new file mode 100644
index 000000000000..b8f623db2d50
--- /dev/null
+++ b/pkgs/by-name/po/polypane/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "polypane";
+  version = "25.0.1";
+
+  src = fetchurl {
+    url = "https://github.com/firstversionist/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";
+    name = "${pname}-${version}.AppImage";
+    sha256 = "0l22z8xh882gprzj4700q2dcf6vh0vbsnjr3zf8w45lacawb1pmw";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname src version;
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname src version;
+
+  extraPkgs = pkgs: [ pkgs.bash ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/${pname}.png \
+      $out/share/icons/hicolor/512x512/apps/${pname}.png
+  '';
+
+  meta = with lib; {
+    description = "The browser for devs who care about their craft and users";
+    longDescription = ''
+      A desktop browser for web devs. Preview viewports side-by-side, audit accessibility, SEO and performance. Built to boost productivity and streamline building and testing.
+    '';
+    homepage = "https://polypane.app/";
+    maintainers = with maintainers; [ kilian, mrtrimble ];
+    platforms = [ "x86_64-linux" ];
+    changelog = "https://polypane.app/docs/changelog/";
+    license = licenses.unfree;
+    mainProgram = "polypane";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9789bd3c3de6..74a97475b6d7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1577,7 +1577,6 @@ mapAliases {
 
     Note that Qt 5 versions of most KDE software will be removed in NixOS 25.11.
   ''; # Added 2025-03-07
-  polypane = throw "'polypane' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-25
   poretools = throw "poretools has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-03
   posix_man_pages = throw "'posix_man_pages' has been renamed to/replaced by 'man-pages-posix'"; # Converted to throw 2024-10-17
   powerdns = pdns; # Added 2022-03-28
