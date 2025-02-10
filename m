From: "meowking" <mr.meowking@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cherry-studio: init at 0.9.21
Date: Mon, 10 Feb 2025 04:47:59 +0000
Message-ID: <380814.patch.5720eaf978fe@nixpkgs.nixlore.dev>
In-Reply-To: <380814@nixpkgs.nixlore.dev>
References: <380814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380814/commits/5720eaf978feba99a1499347cf3206e439159363
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cherry-studio/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ch/cherry-studio/package.nix

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
new file mode 100644
index 000000000000..edfe16895ca3
--- /dev/null
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "cherry-studio";
+  version = "0.9.21";
+  src = fetchurl {
+    url = "https://github.com/CherryHQ/cherry-studio/releases/download/v${version}/Cherry-Studio-${version}-x86_64.AppImage";
+    hash = "sha256-U/uFm7Wg3uKf+D9ET7JyGE6kt7Vk8CZmEwbm79jHHOI=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+    postExtract = ''
+      substituteInPlace $out/cherrystudio.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    '';
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm 444 ${appimageContents}/cherrystudio.desktop $out/share/applications/cherrystudio.desktop
+    install -Dm 444 ${appimageContents}/usr/share/icons/hicolor/0x0/apps/cherrystudio.png \
+      $out/share/icons/hicolor/0x0/apps/cherrystudio.png
+  '';
+
+  meta = {
+    changelog = "https://github.com/CherryHQ/cherry-studio/releases/tag/v${version}";
+    description = "A desktop client that supports for multiple LLM providers";
+    homepage = "https://github.com/CherryHQ/cherry-studio";
+    license = lib.licenses.free;
+    mainProgram = "cherrystudio";
+    maintainers = with lib.maintainers; [
+      meowking
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
