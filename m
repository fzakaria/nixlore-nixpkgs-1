From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedgedriver: init at 130.0.2849.1
Date: Tue, 15 Oct 2024 16:14:31 +0000
Message-ID: <348821.patch.a97965860486@nixpkgs.nixlore.dev>
In-Reply-To: <348821@nixpkgs.nixlore.dev>
References: <348821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348821/commits/a97965860486b2b8e5846b80a73b11af3256bcab
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msedgedriver/package.nix | 84 ++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ms/msedgedriver/package.nix

diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
new file mode 100644
index 000000000000..d576d98ecea3
--- /dev/null
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -0,0 +1,84 @@
+{
+  autoPatchelfHook,
+  fetchzip,
+  glib,
+  lib,
+  libxcb,
+  nspr,
+  nss,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "msedgedriver";
+  # finding a version that has all 4 builds is a pain
+  # https://msedgewebdriverstorage.z22.web.core.windows.net/?form=MA13LH
+  version = "130.0.2849.1";
+
+  src =
+    let
+      inherit (stdenvNoCC.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        x86_64-linux = "linux64";
+        aarch64-linux = "arm64";
+        x86_64-darwin = "mac64";
+        aarch64-darwin = "mac64_m1";
+      };
+
+      hash = selectSystem {
+        x86_64-linux = "sha256-U6YGD2PAhVUa7f+R5pmKLazGLOBbf3bRqzlwIJewA+w=";
+        aarch64-linux = "sha256-QJ1jRw8kkWbT8US5qI8DMZI/7Q8yJWpFXrfzGdxDWKE=";
+        x86_64-darwin = "sha256-Ejcv1DtuEiLJvTsv48AwoCQlFO3xM9PkM3HvZG65AC4=";
+        aarch64-darwin = "sha256-ykn4bYREE6xmJY02WiCRGsGnyWjnmnZM8FemK4XZqhc=";
+      };
+    in
+    fetchzip {
+      url = "https://msedgedriver.azureedge.net/${finalAttrs.version}/edgedriver_${suffix}.zip";
+      inherit hash;
+      stripRoot = false;
+    };
+
+  buildInputs = [
+    glib
+    libxcb
+    nspr
+    nss
+  ];
+
+  nativeBuildInputs = lib.optionals (!stdenvNoCC.hostPlatform.isDarwin) [ autoPatchelfHook ];
+
+  installPhase =
+    if stdenvNoCC.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/{Applications/msedgedriver,bin}
+        cp -R . $out/Applications/msedgedriver
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        install -m777 -D "msedgedriver" $out/bin/msedgedriver
+
+        runHook postInstall
+      '';
+
+  meta = {
+    homepage = "https://developer.microsoft.com/en-us/microsoft-edge/tools/webdriver";
+    description = "WebDriver implementation that controls an Edge browser running on the local machine";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ cholli ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "msedgedriver";
+  };
+})
