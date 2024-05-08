From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openxr-ultraleap-layer: init
Date: Wed, 08 May 2024 15:23:29 +0000
Message-ID: <310138.patch.cffcb2db7995@nixpkgs.nixlore.dev>
In-Reply-To: <310138@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138/commits/cffcb2db799588b9572aa22996678b1c49196dc7
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../op/openxr-ultraleap-layer/package.nix     | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/op/openxr-ultraleap-layer/package.nix

diff --git a/pkgs/by-name/op/openxr-ultraleap-layer/package.nix b/pkgs/by-name/op/openxr-ultraleap-layer/package.nix
new file mode 100644
index 000000000000..e3b411e08efd
--- /dev/null
+++ b/pkgs/by-name/op/openxr-ultraleap-layer/package.nix
@@ -0,0 +1,62 @@
+{
+  autoPatchelfHook,
+  dpkg,
+  fetchurl,
+  lib,
+  stdenv,
+  systemdLibs,
+  ultraleap-hand-tracking-service,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openxr-layer-ultraleap";
+  version = "1.6.5+2486adf9.CI1130164";
+
+  src = fetchurl {
+    url = "https://repo.ultraleap.com/apt/pool/main/o/openxr-layer-ultraleap/openxr-layer-ultraleap_1.6.5%2B2486adf9.CI1130164_amd64.deb";
+    hash = "sha256-OWPJCk55DNnuA8kUmzqG0FIChSnbwBQhWRBUripM7Yo=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc
+    systemdLibs
+    ultraleap-hand-tracking-service
+  ];
+
+  strictDeps = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d "$out/lib"
+    cp -Tr "usr/lib/openxr-layer-ultraleap" "$out/lib"
+
+    install -d "$out/share/doc"
+    cp -Tr "usr/share/doc" "$out/share/doc"
+
+    local layer_path="share/openxr/1/api_layers/implicit.d/XrApiLayer_Ultraleap.json"
+    install -Dm644 "usr/$layer_path" "$out/$layer_path"
+    substituteInPlace "$out/$layer_path" \
+      --replace-fail \
+        "/usr/lib/openxr-layer-ultraleap/libUltraleapHandTracking.so.1.6.5.0" \
+        "$out/lib/libUltraleapHandTracking.so.1.6.5.0"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Ultraleap Hand Tracking OpenXR layer";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      pandapip1
+    ];
+  };
+})
