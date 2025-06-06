From: "Zachary Weiss" <20050953+zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluebubbles-server: init at 1.9.9
Date: Fri, 06 Jun 2025 14:06:00 +0000
Message-ID: <414528.patch.0a06940cb421@nixpkgs.nixlore.dev>
In-Reply-To: <414528@nixpkgs.nixlore.dev>
References: <414528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414528/commits/0a06940cb4212b8a2994ab26d4ce849c5c412546
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/bl/bluebubbles-server/package.nix | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluebubbles-server/package.nix

diff --git a/pkgs/by-name/bl/bluebubbles-server/package.nix b/pkgs/by-name/bl/bluebubbles-server/package.nix
new file mode 100644
index 000000000000..9d03e74e105e
--- /dev/null
+++ b/pkgs/by-name/bl/bluebubbles-server/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchurl,
+  undmg,
+  stdenvNoCC,
+}:
+let
+  releaseUrl = "https://github.com/BlueBubblesApp/bluebubbles-server/releases/download";
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "bluebubbles-server";
+  version = "1.9.9";
+
+  src =
+    fetchurl
+      {
+        x86_64-darwin = {
+          url = "${releaseUrl}/v${version}/BlueBubbles-${version}.dmg";
+          hash = "sha256-loHmX2AhSmqV870StXvUzIrW2PWM2cHYgRsqRgatfAQ=";
+        };
+        aarch64-darwin = {
+          url = "${releaseUrl}/v${version}/BlueBubbles-${version}-arm64.dmg";
+          hash = "sha256-+v1lDIg/UudJSmYl5FJJ8hRNGXN4pNVxQ8z2GYuy6GI=";
+        };
+      }
+      .${stdenvNoCC.hostPlatform.system}
+        or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = "BlueBubbles.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/BlueBubbles.app
+    cp -R . $out/Applications/BlueBubbles.app
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Server for the BlueBubbles messaging app";
+    homepage = "https://github.com/BlueBubblesApp/bluebubbles-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ zacharyweiss ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
