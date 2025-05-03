From: "Petr Hodina" <phodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oakctl: init at 0.2.12
Date: Sat, 03 May 2025 10:56:37 +0000
Message-ID: <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
In-Reply-To: <403889@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889/commits/6dd743e44f453c52cb6d1320a4dbb3a0f4cf4e3a
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oakctl/package.nix | 80 ++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/oa/oakctl/package.nix

diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
new file mode 100644
index 000000000000..1b0de871f1d0
--- /dev/null
+++ b/pkgs/by-name/oa/oakctl/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libgcc,
+  autoPatchelfHook,
+  testers,
+  oakctl,
+}:
+
+let
+  version = "0.2.12";
+
+  # Note: Extracted from install script
+  # https://oakctl-releases.luxonis.com/oakctl-installer.sh
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://oakctl-releases.luxonis.com/data/${version}/linux_x86_64/oakctl";
+      hash = "sha256-HCnFD0LD6sQp9k3SP2g4svjA5/kLvfrnN+IwiuMWGCY=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://oakctl-releases.luxonis.com/data/${version}/linux_aarch64/oakctl";
+      hash = "sha256-1oJQs57/tW3rsMM+LAuKiBUf1aKOKFoPQAMcVUfXqlE=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://oakctl-releases.luxonis.com/data/${version}/darwin_arm64/oakctl";
+      hash = "sha256-arS2qfd/Z/ZCNWAKD9bc2PMwkhVtO5WViTibMST7zd8=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://oakctl-releases.luxonis.com/data/${version}/darwin_x86_64/oakctl";
+      hash = "sha256-yyvDQbFEtlB8xmdbxquy22wAIUcCSVchP/AuSpi4TAU=";
+    };
+  };
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oakctl";
+  inherit version src;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  passthru.tests.version = testers.testVersion {
+    command = "HOME=$TMPDIR oakctl version";
+    package = oakctl;
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libgcc ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -D -m 0755 $src $out/bin/${finalAttrs.pname}
+
+    runHook postInstall
+  '';
+
+  # Note: The command 'oakctl self-update' won't work as the binary is located in the nix/store
+  meta = {
+    description = "Tool to interact with Luxonis OAK4 cameras";
+    homepage = "https://rvc4.docs.luxonis.com/software/tools/oakctl";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "oakctl";
+    maintainers = with lib.maintainers; [ phodina ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
