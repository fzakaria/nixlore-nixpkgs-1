From: "Marcos Benevides" <marcos.schonfinkel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openinfraquote: init at v1.10.0
Date: Mon, 19 May 2025 01:00:24 +0000
Message-ID: <408563.patch.5c3afcfa3f7d@nixpkgs.nixlore.dev>
In-Reply-To: <408563@nixpkgs.nixlore.dev>
References: <408563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408563/commits/5c3afcfa3f7d3480c4b826546225d12e85118718
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--------

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/op/openinfraquote/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/op/openinfraquote/package.nix

diff --git a/pkgs/by-name/op/openinfraquote/package.nix b/pkgs/by-name/op/openinfraquote/package.nix
new file mode 100644
index 000000000000..2fe681881593
--- /dev/null
+++ b/pkgs/by-name/op/openinfraquote/package.nix
@@ -0,0 +1,67 @@
+{
+  autoPatchelfHook,
+  lib,
+  stdenv,
+  fetchurl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openinfraquote";
+  version = "1.10.0";
+
+  src =
+    let
+      selectSystem =
+        attrs:
+        attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+      suffix = selectSystem {
+        aarch64-linux = "linux-arm64";
+        x86_64-darwin = "darwin-amd64";
+        x86_64-linux = "linux-amd64";
+      };
+      hash = selectSystem {
+        aarch64-linux = "sha256-cS9RPUQSmeoMFgclbg7GAMNuwtRiZlXLzo4v3onj1lU=";
+        x86_64-darwin = "sha256-O8oZOWLj83WcjUAuNS8WoUgYEkOMdB7uocZD7vMVIhw=";
+        x86_64-linux = "sha256-27Ceina/cB4+WMwQbawmSWq5i3CL267IpwQkN0onJw0";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/terrateamio/openinfraquote/releases/download/v${finalAttrs.version}/oiq-${suffix}-v${finalAttrs.version}.tar.gz";
+      inherit hash;
+    };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  dontBuild = true;
+  dontStrip = stdenv.hostPlatform.isDarwin;
+
+  unpackPhase = ''
+    tar -xzf $src
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 oiq -t $out/bin
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/oiq --help
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    description = "Fast, open-source tool for estimating infrastructure costs from Terraform plans and state files";
+    mainProgram = "oiq";
+    maintainers = with lib.maintainers; [ mtrsk ];
+    license = lib.licenses.mpl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    homepage = "https://openinfraquote.readthedocs.io/en/latest/";
+  };
+})
