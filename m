From: "Denis Lavrushko" <dlavrushko@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kubectl-sniff:init at 1.6.2
Date: Thu, 01 Aug 2024 19:33:47 +0000
Message-ID: <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
In-Reply-To: <331587@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587/commits/3f817ed40380fc886a62efa2fcf6f3f6c2e462a3
X-GitHub-Login: behoof4mind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix nixfmt-check

Revert "fix nixfmt-check"

This reverts commit a7ad539722a34b6a936a2c0203d655cde29afb54.

fix format by nixpkgs-fmt

fix format by nixfmt-rfc-style

roll-back mainteiners-list.nix

apply changes requested by @gador
---
 .../networking/cluster/ksniff/default.nix     | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/ksniff/default.nix

diff --git a/pkgs/applications/networking/cluster/ksniff/default.nix b/pkgs/applications/networking/cluster/ksniff/default.nix
new file mode 100644
index 000000000000..00c0c98d7134
--- /dev/null
+++ b/pkgs/applications/networking/cluster/ksniff/default.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  fetchurl,
+  unzip,
+  lib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ksniff";
+  version = "1.6.2";
+
+  src = fetchurl {
+    url = "https://github.com/eldadru/ksniff/releases/download/v${version}/ksniff.zip";
+    hash = "sha256-xZtcnqhNbLdxCW8SRskZtxOJ+dQjToWPSSkgiVflYf0=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  unpackPhase = ''
+    unzip $src -d $out
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    rm $out/LICENSE
+    cp $out/static-tcpdump $out/bin/static-tcpdump
+    case ${stdenv.hostPlatform.system} in
+      x86_64-linux)
+        cp $out/kubectl-sniff $out/bin/kubectl-sniff
+        ;;
+      x86_64-darwin)
+        cp $out/kubectl-sniff-darwin $out/bin/kubectl-sniff
+        ;;
+      aarch64-darwin)
+        cp $out/kubectl-sniff-darwin-arm64 $out/bin/kubectl-sniff
+        ;;
+      *)
+        echo "Unsupported system: ${stdenv.hostPlatform.system}"
+        exit 1
+        ;;
+    esac
+  '';
+
+  meta = {
+    description = "Kubernetes CLI plugin for live capture of network traffic between pods";
+    homepage = "https://github.com/eldadru/ksniff";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ behoof4mind ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
