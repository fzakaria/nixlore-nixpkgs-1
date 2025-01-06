From: "Pawel Kruszewski" <pawel.kruszewski@o2.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eid-sk: init at 5.0
Date: Mon, 06 Jan 2025 21:13:57 +0000
Message-ID: <371555.patch.29f825fedcdd@nixpkgs.nixlore.dev>
In-Reply-To: <371555@nixpkgs.nixlore.dev>
References: <371555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371555/commits/29f825fedcdd82a9c455749cf9b1a6a8cebc5575
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-sk/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ei/eid-sk/package.nix

diff --git a/pkgs/by-name/ei/eid-sk/package.nix b/pkgs/by-name/ei/eid-sk/package.nix
new file mode 100644
index 000000000000..654c9a9a9ee6
--- /dev/null
+++ b/pkgs/by-name/ei/eid-sk/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  appimageTools,
+  fetchzip,
+}:
+
+let
+  pname = "eid-sk";
+  version = "5.0";
+
+  src = fetchzip {
+    url = "https://eidas.minv.sk/downloadservice/eidklient/linux/eID_klient_x86_64.tar.gz";
+    hash = "sha256-NQC0ZhlX2VzRZ2KkFOAIBdThgOlGSbgBAfRaXmEw2Lk=";
+    stripRoot = false;
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version;
+    src = "${src}/eID_klient-x86_64.AppImage";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version;
+
+  src = "${src}/eID_klient-x86_64.AppImage";
+
+  extraPkgs = pkgs: [ pkgs.pcsclite ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/eid-klient-mw.desktop $out/share/applications/${pname}.desktop
+    install -m 444 -D ${appimageContents}/sk_logo.svg $out/share/icons/hicolor/512x512/apps/sk_logo.svg
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace "Exec=AppRun --no-sandbox %U" "Exec=$out/bin/eID_Client"
+  '';
+
+  meta = with lib; {
+    description = "eID client application (Slovak)";
+    longDescription = ''
+      Allows user authentication and digital signatures with Slovak ID cards.
+
+      Also requires a running pcscd service and compatible card reader:
+
+          services.pcscd.enable = true;
+
+      To use eIDs in Firefox in NixOS use follwing configuration:
+
+          programs.firefox.enable = true;
+          programs.firefox.nativeMessagingHosts.euwebid = true;
+    '';
+    homepage = "https://www.slovensko.sk";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ ktor ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
