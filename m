From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magento-cloud: init at 1.46.1
Date: Wed, 08 Jan 2025 23:09:50 +0000
Message-ID: <372239.patch.e5aac1511b64@nixpkgs.nixlore.dev>
In-Reply-To: <372239@nixpkgs.nixlore.dev>
References: <372239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372239/commits/e5aac1511b64086ecbdfb902bf095f7dc0c83d57
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magento-cloud/package.nix | 53 +++++++++++++++++++++++
 pkgs/by-name/ma/magento-cloud/update.sh   |  6 +++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ma/magento-cloud/package.nix
 create mode 100755 pkgs/by-name/ma/magento-cloud/update.sh

diff --git a/pkgs/by-name/ma/magento-cloud/package.nix b/pkgs/by-name/ma/magento-cloud/package.nix
new file mode 100644
index 000000000000..73a85f777c4c
--- /dev/null
+++ b/pkgs/by-name/ma/magento-cloud/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeBinaryWrapper,
+  php,
+  testers,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "magento-cloud";
+  version = "1.46.1";
+
+  src = fetchurl {
+    url = "https://accounts.magento.cloud/sites/default/files/magento-cloud-v${finalAttrs.version}.phar";
+    hash = "sha256-QrrD5pz6Juov1u3QYcuLr6aEKe/4DX5wFKs+hp6KjJ8=";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -D ${finalAttrs.src} $out/libexec/magento-cloud/magento-cloud.phar
+    makeWrapper ${lib.getExe php} $out/bin/magento-cloud \
+      --add-flags "$out/libexec/magento-cloud/magento-cloud.phar"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "HOME=$TMPDIR magento-cloud --version";
+    };
+  };
+
+  meta = {
+    homepage = "https://experienceleague.adobe.com/en/docs/commerce-cloud-service/user-guide/dev-tools/cloud-cli/cloud-cli-overview";
+    description = "Adobe Commerce Cloud CLI";
+    longDescription = ''
+      Adobe Commerce Cloud CLI enables developers and system administrators the ability to manage Cloud projects and environments, perform routines and run automation tasks locally.
+    '';
+    mainProgram = "magento-cloud";
+    maintainers = with lib.maintainers; [ piotrkwiecinski ];
+    license = lib.licenses.unfree;
+  };
+})
diff --git a/pkgs/by-name/ma/magento-cloud/update.sh b/pkgs/by-name/ma/magento-cloud/update.sh
new file mode 100755
index 000000000000..238015c89666
--- /dev/null
+++ b/pkgs/by-name/ma/magento-cloud/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash curl jq nix-update cacert git
+set -euo pipefail
+
+new_version="$(curl https://accounts.magento.cloud/cli/manifest.json | jq --raw-output .[0].version)"
+nix-update magento-cloud --version "$new_version"
