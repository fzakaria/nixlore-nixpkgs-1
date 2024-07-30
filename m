From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qodana-cli: init at 2024.1.8
Date: Tue, 30 Jul 2024 11:55:20 +0000
Message-ID: <331073.patch.d3ec53a6d040@nixpkgs.nixlore.dev>
In-Reply-To: <331073@nixpkgs.nixlore.dev>
References: <331073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331073/commits/d3ec53a6d04012499591c8857de507f35a72a3cc
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qodana-cli/package.nix | 60 ++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/qo/qodana-cli/package.nix

diff --git a/pkgs/by-name/qo/qodana-cli/package.nix b/pkgs/by-name/qo/qodana-cli/package.nix
new file mode 100644
index 000000000000..d62b659790f1
--- /dev/null
+++ b/pkgs/by-name/qo/qodana-cli/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+let
+  platforms = {
+    x86_64-linux = {
+      filename = "qodana_linux_x86_64";
+      hash = "sha256-5dMwLlwA1r3A9TD05IUoBbiKvGXzSUO8QqYb0z4L1cU=";
+    };
+    x86_64-darwin = {
+      filename = "qodana_darwin_x86_64";
+      hash = "sha256-j8vrpoAm8zoNJlsGS7tgfobId11Omq3gyr8bJiCtYBU=";
+    };
+    aarch64-linux = {
+      filename = "qodana_linux_arm64";
+      hash = "sha256-8bi6G+XcRTuofeT3XF+G5ZRFuxPeQH+AnORHWgSxpw0=";
+    };
+    aarch64-darwin = {
+      filename = "qodana_darwin_arm64";
+      hash = "sha256-uAFn9aT/LAVGcbmFqx3MTVnRSchv0RVZNVQ61NBceqc=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  version = "2024.1.8";
+  pname = "qodana-cli";
+
+  # Qodana cannot currently be built from source because it uses a private git submodule
+  src =
+    let
+      p = platforms.${stdenv.hostPlatform.system};
+    in
+    fetchurl {
+      url = "https://github.com/JetBrains/qodana-cli/releases/download/v${finalAttrs.version}/${p.filename}";
+      hash = p.hash;
+    };
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -DTm755 $src $out/bin/qodana-cli
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/JetBrains/qodana-cli";
+    description = "JetBrains Qodana’s official command line tool";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.asl20;
+    platforms = builtins.attrNames platforms;
+    maintainers = [ lib.maintainers.ners ];
+  };
+})
