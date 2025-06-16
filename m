From: "Danny Breyfogle" <27653146+dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbt-fusion: init at 2.0.0-beta.33
Date: Mon, 16 Jun 2025 22:13:02 +0000
Message-ID: <417372.patch.bce6549f9b20@nixpkgs.nixlore.dev>
In-Reply-To: <417372@nixpkgs.nixlore.dev>
References: <417372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417372/commits/bce6549f9b209d8fd95f76cc8674bdb136efa3f9
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbt-fusion/package.nix | 75 ++++++++++++++++++++++++++
 pkgs/by-name/db/dbt-fusion/update.sh   | 55 +++++++++++++++++++
 2 files changed, 130 insertions(+)
 create mode 100644 pkgs/by-name/db/dbt-fusion/package.nix
 create mode 100755 pkgs/by-name/db/dbt-fusion/update.sh

diff --git a/pkgs/by-name/db/dbt-fusion/package.nix b/pkgs/by-name/db/dbt-fusion/package.nix
new file mode 100644
index 000000000000..e3dc4848c8d2
--- /dev/null
+++ b/pkgs/by-name/db/dbt-fusion/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+  libgcc,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+  throwSystem = throw "Unsupported system: ${system}";
+  systemToPlatform = {
+    "x86_64-linux" = {
+      name = "x86_64-unknown-linux-gnu";
+      dbtHash = "sha256-5E7/XzLvEQBM9R/EaJm0KKIYL7JjjedLSDQAceGqzQs=";
+      lspHash = "sha256-86V9u4LM4hzHL+Kw+2FxFYIzfAtOqPdo0PimI/f0+s8=";
+    };
+    "aarch64-linux" = {
+      name = "aarch64-unknown-linux-gnu";
+      dbtHash = "sha256-+3H4OUaOINnp8EqHtO1xp/jj0yxQx8wh0Pwhs7tEaOI=";
+      lspHash = "sha256-Dse1jxD+1zPFX/tvzv+C1+UuTycYcurpf7SRpv4NM/o=";
+    };
+    "x86_64-darwin" = {
+      name = "x86_64-apple-darwin";
+      dbtHash = "sha256-Nww2/Xhed7g+AEmHPkClsjZa+EPIltFl2grjx5DLSNo=";
+      lspHash = "sha256-Qq3Pgu6N8p33NQ6Do32SsJoK1uevLrBRDPwWkso6rB8=";
+    };
+    "aarch64-darwin" = {
+      name = "aarch64-apple-darwin";
+      dbtHash = "sha256-Nj7SlbNsCNhfWCi/AEt+hNJrg6Gp1x+GD8cBrVWTgJs=";
+      lspHash = "sha256-RFPjAYvpAPtnbcMiXVETrvYjDkJ8kMFEatrxgRjqQQ0=";
+    };
+  };
+  platform = systemToPlatform.${system} or throwSystem;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dbt-fusion";
+  version = "2.0.0-beta.33";
+
+  srcs = [
+    (fetchurl {
+      url = "https://public.cdn.getdbt.com/fs/cli/fs-v${finalAttrs.version}-${platform.name}.tar.gz";
+      hash = platform.dbtHash;
+    })
+    (fetchurl {
+      url = "https://public.cdn.getdbt.com/fs/lsp/fs-lsp-v${finalAttrs.version}-${platform.name}.tar.gz";
+      hash = platform.lspHash;
+    })
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = [ libgcc ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+    install -m755 -D dbt $out/bin/dbtf
+    install -m755 -D dbt-lsp $out/bin/dbt-lsp
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    changelog = "https://github.com/dbt-labs/dbt-fusion/blob/main/CHANGELOG.md";
+    description = "Next-generation engine for dbt";
+    homepage = "https://github.com/dbt-labs/dbt-fusion";
+    license = lib.licenses.elastic20;
+    mainProgram = "dbtf";
+    maintainers = with lib.maintainers; [ dbreyfogle ];
+    platforms = lib.attrNames systemToPlatform;
+  };
+})
diff --git a/pkgs/by-name/db/dbt-fusion/update.sh b/pkgs/by-name/db/dbt-fusion/update.sh
new file mode 100755
index 000000000000..dc81d4f947c7
--- /dev/null
+++ b/pkgs/by-name/db/dbt-fusion/update.sh
@@ -0,0 +1,55 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused nix-prefetch
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+NIX_DRV="$ROOT/package.nix"
+if [ ! -f "$NIX_DRV" ]; then
+  echo "ERROR: cannot find package.nix in $ROOT"
+  exit 1
+fi
+
+fetch_dbt_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://public.cdn.getdbt.com/fs/cli/fs-v${VER}-${ARCH}.tar.gz"
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")"
+}
+
+fetch_lsp_arch() {
+  VER="$1"; ARCH="$2"
+  URL="https://public.cdn.getdbt.com/fs/lsp/fs-lsp-v${VER}-${ARCH}.tar.gz"
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$URL")"
+}
+
+replace_dbt_hash() {
+  sed -i "/\"$1\" = {/,/};/ s#dbtHash = \"sha256-.\{44\}\"#dbtHash = \"$2\"#" "$NIX_DRV"
+}
+
+replace_lsp_hash() {
+  sed -i "/\"$1\" = {/,/};/ s#lspHash = \"sha256-.\{44\}\"#lspHash = \"$2\"#" "$NIX_DRV"
+}
+
+FUSION_VER=$(curl -s "https://public.cdn.getdbt.com/fs/latest.json" | sed -n 's/.*"tag": *"v\([^"]*\)".*/\1/p')
+
+sed -i "s/version = \".*\"/version = \"$FUSION_VER\"/" "$NIX_DRV"
+
+FUSION_LINUX_X64_DBT_HASH=$(fetch_dbt_arch "$FUSION_VER" "x86_64-unknown-linux-gnu")
+FUSION_LINUX_AARCH64_DBT_HASH=$(fetch_dbt_arch "$FUSION_VER" "aarch64-unknown-linux-gnu")
+FUSION_DARWIN_X64_DBT_HASH=$(fetch_dbt_arch "$FUSION_VER" "x86_64-apple-darwin")
+FUSION_DARWIN_AARCH64_DBT_HASH=$(fetch_dbt_arch "$FUSION_VER" "aarch64-apple-darwin")
+
+replace_dbt_hash "x86_64-linux" "$FUSION_LINUX_X64_DBT_HASH"
+replace_dbt_hash "aarch64-linux" "$FUSION_LINUX_AARCH64_DBT_HASH"
+replace_dbt_hash "x86_64-darwin" "$FUSION_DARWIN_X64_DBT_HASH"
+replace_dbt_hash "aarch64-darwin" "$FUSION_DARWIN_AARCH64_DBT_HASH"
+
+FUSION_LINUX_X64_LSP_HASH=$(fetch_lsp_arch "$FUSION_VER" "x86_64-unknown-linux-gnu")
+FUSION_LINUX_AARCH64_LSP_HASH=$(fetch_lsp_arch "$FUSION_VER" "aarch64-unknown-linux-gnu")
+FUSION_DARWIN_X64_LSP_HASH=$(fetch_lsp_arch "$FUSION_VER" "x86_64-apple-darwin")
+FUSION_DARWIN_AARCH64_LSP_HASH=$(fetch_lsp_arch "$FUSION_VER" "aarch64-apple-darwin")
+
+replace_lsp_hash "x86_64-linux" "$FUSION_LINUX_X64_LSP_HASH"
+replace_lsp_hash "aarch64-linux" "$FUSION_LINUX_AARCH64_LSP_HASH"
+replace_lsp_hash "x86_64-darwin" "$FUSION_DARWIN_X64_LSP_HASH"
+replace_lsp_hash "aarch64-darwin" "$FUSION_DARWIN_AARCH64_LSP_HASH"
