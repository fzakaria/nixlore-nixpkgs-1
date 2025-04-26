From: "Manuel Fragner" <manuel.f@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefly-iota-desktop: init at 2.0.12
Date: Sat, 26 Apr 2025 16:51:05 +0000
Message-ID: <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
In-Reply-To: <402073@nixpkgs.nixlore.dev>
References: <402073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402073/commits/7f09234dba82eb4a20ccf5776982a8359191af49
X-GitHub-Login: MfCrizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firefly-iota-desktop/package.nix       | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/fi/firefly-iota-desktop/package.nix

diff --git a/pkgs/by-name/fi/firefly-iota-desktop/package.nix b/pkgs/by-name/fi/firefly-iota-desktop/package.nix
new file mode 100644
index 000000000000..78bf8d571451
--- /dev/null
+++ b/pkgs/by-name/fi/firefly-iota-desktop/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "firefly-iota-desktop";
+  version = "2.0.12";
+  src = fetchurl {
+    url = "https://github.com/iotaledger/firefly/releases/download/desktop-iota-${version}/firefly-iota-desktop-${version}.AppImage";
+    hash = "sha256-V+RbrEcZWmbHurNhme1EufYHtECX93wXhlgJNG1E4tU=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraPkgs = pkgs: [ pkgs.libsecret ];
+
+  extraInstallCommands = ''
+    install -D -m 444 ${appimageContents}/desktop.desktop $out/share/applications/firefly-iota-desktop.desktop
+    install -D -m 444 ${appimageContents}/desktop.png $out/share/pixmaps/firefly-iota-desktop.png
+    substituteInPlace $out/share/applications/firefly-iota-desktop.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=firefly-iota-desktop' \
+      --replace-fail 'Icon=desktop' 'Icon=firefly-iota-desktop'
+  '';
+
+  meta = {
+    description = "Firefly IOTA Wallet";
+    homepage = "https://firefly.iota.org";
+    changelog = "https://github.com/iotaledger/firefly/releases/tag/desktop-iota-${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mfcrizz ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "firefly-iota-desktop";
+  };
+}
