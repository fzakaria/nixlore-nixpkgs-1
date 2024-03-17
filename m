From: "tgunnoe" <taylor.gunnoe@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beyond-all-reason: init at 1.2988.0
Date: Sun, 17 Mar 2024 00:23:09 +0000
Message-ID: <296531.patch.27be3069ae32@nixpkgs.nixlore.dev>
In-Reply-To: <296531@nixpkgs.nixlore.dev>
References: <296531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296531/commits/27be3069ae32c77c75f2760c5a37bbcc68e2e450
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beyond-all-reason/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/be/beyond-all-reason/package.nix

diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
new file mode 100644
index 000000000000..a78832842c30
--- /dev/null
+++ b/pkgs/by-name/be/beyond-all-reason/package.nix
@@ -0,0 +1,29 @@
+{ lib, appimageTools, fetchurl, openal }:
+
+appimageTools.wrapType2 rec {
+  name = "beyond-all-reason";
+  version = "1.2988.0";
+
+  src = fetchurl {
+    url = "https://github.com/beyond-all-reason/BYAR-Chobby/releases/download/v${version}/Beyond-All-Reason-${version}.AppImage";
+    sha256 = "sha256-ZJW5BdxxqyrM2TJTO0SBp4BXt3ILyi77EZx73X8hqJE=";
+  };
+
+  extraInstallCommands = let
+    appimageContents = appimageTools.extract { inherit name src; };
+    in ''
+      install -m 444 -D ${appimageContents}/${name}.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/${name}.desktop \
+        --replace 'Exec=AppRun' 'Exec=${name}'
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+  extraPkgs = pkgs: [ openal ];
+  meta = with lib; {
+    description = "Open source RTS game built on top of the Spring RTS Engine";
+    homepage = "https://github.com/beyond-all-reason/beyond-all-reason";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ tgunnoe ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "beyond-all-reason";
+  };
+}
