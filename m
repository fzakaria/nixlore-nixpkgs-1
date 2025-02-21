From: "TudbuT" <forge-public@mail.tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recaf-launcher: init at 0.8.1
Date: Fri, 21 Feb 2025 19:46:07 +0000
Message-ID: <384026.patch.3786e6ab5ea2@nixpkgs.nixlore.dev>
In-Reply-To: <384026@nixpkgs.nixlore.dev>
References: <384026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384026/commits/3786e6ab5ea2baf1b463eaee883fe56ac4e9ca44
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recaf-launcher/package.nix | 46 ++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/re/recaf-launcher/package.nix

diff --git a/pkgs/by-name/re/recaf-launcher/package.nix b/pkgs/by-name/re/recaf-launcher/package.nix
new file mode 100644
index 000000000000..1c869bf20cba
--- /dev/null
+++ b/pkgs/by-name/re/recaf-launcher/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildFHSEnv,
+}:
+let
+  version = "0.8.1";
+  jar = fetchurl {
+    url = "https://github.com/Col-E/Recaf-Launcher/releases/download/${version}/recaf-gui-${version}.jar";
+    hash = "sha256-RHsI8z/orwR9b9s+LrrOHpxpr82J6YOpnfik3dnlsvI=";
+  };
+in
+buildFHSEnv {
+  pname = "recaf-launcher";
+  inherit version;
+
+  targetPkgs =
+    p: with p; [
+      jar
+
+      openjdk23
+      xorg.libX11
+      at-spi2-atk
+      cairo
+      gdk-pixbuf
+      glib
+      gtk3
+      pango
+      xorg.libXtst
+      xorg.libX11
+      xorg_sys_opengl
+    ];
+
+  runScript = "java -jar ${jar}";
+
+  meta = {
+    description = "Simple launcher for Recaf 4.X and above - a modern Java bytecode editor";
+    homepage = "https://recaf.coley.software";
+    changelog = "https://github.com/Col-E/Recaf-Launcher/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tudbut ];
+    mainProgram = "recaf-launcher";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+}
