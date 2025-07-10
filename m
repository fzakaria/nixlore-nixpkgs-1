From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roblox-studio: init at 0.681.0.6810806
Date: Thu, 10 Jul 2025 18:11:07 +0000
Message-ID: <424118.patch.a9445f54dc52@nixpkgs.nixlore.dev>
In-Reply-To: <424118@nixpkgs.nixlore.dev>
References: <424118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424118/commits/a9445f54dc528f2f2338024d87bc58e4dafd971b
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roblox-studio/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ro/roblox-studio/package.nix

diff --git a/pkgs/by-name/ro/roblox-studio/package.nix b/pkgs/by-name/ro/roblox-studio/package.nix
new file mode 100644
index 000000000000..155c6ae69bba
--- /dev/null
+++ b/pkgs/by-name/ro/roblox-studio/package.nix
@@ -0,0 +1,42 @@
+{
+  stdenvNoCC,
+  fetchzip,
+  lib,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "roblox-studio";
+  version = "0.681.0.6810806";
+
+  src = fetchzip {
+    url = "https://setup.rbxcdn.com/mac${
+      if (stdenvNoCC.hostPlatform.isAarch64) then "/arm64" else ""
+    }/version-cbe19a016a4e4b69-RobloxStudioApp.zip";
+    hash =
+      if (stdenvNoCC.hostPlatform.isAarch64) then
+        "sha256-P66gu3cBf634N8TycQ26D1XRngJOsO1FdWR97+QzNhc="
+      else
+        "sha256-KtErAXWoFXiFdIiIe3mnxMj3fNPUPLGo+F8phlk4l20=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R RobloxStudio.app/ "$out/Applications/Roblox Studio.app"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Game engine of the Roblox platform";
+    homepage = "https://create.roblox.com/docs/studio";
+    downloadPage = "https://www.roblox.com/download/studio";
+    license = lib.licenses.unfreeRedistributable;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      # Looking for a new maintainer!
+    ];
+    platforms = lib.platforms.darwin;
+  };
+}
