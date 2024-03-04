From: "Jose Cardoso" <65740649+asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terramate-bin: init at 0.8.3
Date: Mon, 04 Mar 2024 13:57:20 +0000
Message-ID: <293256.patch.883dd23ab0eb@nixpkgs.nixlore.dev>
In-Reply-To: <293256@nixpkgs.nixlore.dev>
References: <293256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293256/commits/883dd23ab0eb5630cd6d017eacd26d90d48e460d
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terramate-bin/package.nix | 69 +++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/te/terramate-bin/package.nix

diff --git a/pkgs/by-name/te/terramate-bin/package.nix b/pkgs/by-name/te/terramate-bin/package.nix
new file mode 100644
index 000000000000..741aac6dc2a2
--- /dev/null
+++ b/pkgs/by-name/te/terramate-bin/package.nix
@@ -0,0 +1,69 @@
+{ lib
+, fetchurl
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "terramate-bin";
+  version = "0.8.3";
+
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        aarch64-darwin = "darwin_arm64";
+        aarch64-linux = "linux_arm64";
+        i686-linux = "linux_i386";
+        x86_64-darwin = "darwin_x86_64";
+        x86_64-linux = "linux_x86_64";
+      };
+      sha256 = selectSystem {
+        aarch64-darwin = "sha256-OGrasXlVtxsFB7l9cv3sbqlma6EcIlMAglkBVID+NZI=";
+        aarch64-linux = "sha256-mVHBEHabSD6l/fAofgkAWicMSSweM9y333w7/Zw5dJQ=";
+        i686-linux = "sha256-YIlw4GUhQxl9GzUkd022PVOw1cKgFEGRCGf78COGO2U=";
+        x86_64-darwin = "sha256-jmiEJacNnxENG23+lUvJlp81KzEElpHzyIofQOpmdPI=";
+        x86_64-linux = "sha256-Ta7blq7OXMF7PuR3bJ9oLu4Oi6HUOuHLsmXNIbwOe/M=";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/terramate-io/terramate/releases/download/v${version}/terramate_${version}_${suffix}.tar.gz";
+      inherit sha256;
+    };
+
+  doInstallCheck = true;
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontPatchELF = true;
+  dontPatchShebangs = true;
+  dontStrip = stdenv.isDarwin;
+
+  noAuditTmpdir = true;
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    install -D terramate $out/bin/terramate
+    install -D terramate-ls $out/bin/terramate-ls
+    runHook postInstall
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/terramate version
+    $out/bin/terramate-ls -version
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Adds code generation, stacks, orchestration, change detection, data sharing and more to Terraform";
+    homepage = "https://github.com/terramate-io/terramate";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ asininemonkey ];
+    mainProgram = "terramate";
+    platforms = [ "aarch64-darwin" "aarch64-linux" "i686-linux" "x86_64-darwin" "x86_64-linux" ];
+  };
+}
