From: "Jakub Pravda" <me@jakubpravda.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add shadow package
Date: Fri, 13 Dec 2024 21:55:30 +0000
Message-ID: <365034.patch.a195de7f3bc6@nixpkgs.nixlore.dev>
In-Reply-To: <365034@nixpkgs.nixlore.dev>
References: <365034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365034/commits/a195de7f3bc63cc988def57d6465ebf84723f8dd
X-GitHub-Login: jakub-pravda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadow-launcher/package.nix | 44 +++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/sh/shadow-launcher/package.nix

diff --git a/pkgs/by-name/sh/shadow-launcher/package.nix b/pkgs/by-name/sh/shadow-launcher/package.nix
new file mode 100644
index 000000000000..67a0d2e42a90
--- /dev/null
+++ b/pkgs/by-name/sh/shadow-launcher/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "shadow-launcher";
+  version = "9.9.10132";
+  channel = "prod";
+  src = fetchurl {
+    url = "https://update.shadow.tech/launcher/${channel}/linux/ubuntu_18.04/ShadowPC-${version}.AppImage";
+    hash = "sha256-evwt7S2jxyFq9Kmx4OvX4Kuabuq2fM2PWp3GI2YCe/c=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
+    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/
+    substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      libinput
+      libva
+      xorg.libX11
+      xorg.libXau
+      xorg.libXdmcp
+    ];
+
+  meta = {
+    description = "Shadow PC is a cloud platform designed to provide users with access to high-performance Windows machine for gaming, creative work, and business applications.";
+    homepage = "https://shadow.tech/";
+    license = lib.licenses.unfree;
+    mainProgram = "shadow-launcher";
+    maintainers = with lib.maintainers; [ jacfal ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
