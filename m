From: "Rutger" <rutgerdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pgsql-tools: init at 2.0.6
Date: Tue, 01 Jul 2025 06:41:59 +0000
Message-ID: <421399.patch.a00f5db94f89@nixpkgs.nixlore.dev>
In-Reply-To: <421399@nixpkgs.nixlore.dev>
References: <421399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421399/commits/a00f5db94f89461835b670ab173f12f0d7256009
X-GitHub-Login: Rutgerdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  5 ++
 pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh | 32 +++++++++++++
 pkgs/by-name/pg/pgsql-tools/package.nix     | 51 +++++++++++++++++++++
 3 files changed, 88 insertions(+)
 create mode 100755 pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh
 create mode 100644 pkgs/by-name/pg/pgsql-tools/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0948ed79fad0..6566cb2643fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21991,6 +21991,11 @@
     githubId = 2660;
     name = "Russell Sim";
   };
+  rutgerdj = {
+    github = "rutgerdj";
+    githubId = 35080130;
+    name = "Rutger";
+  };
   rutherther = {
     name = "Rutherther";
     email = "rutherther@proton.me";
diff --git a/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh b/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh
new file mode 100755
index 000000000000..17aff7e319e9
--- /dev/null
+++ b/pkgs/by-name/pg/pgsql-tools/fetch_hashes.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+VERSION="2.0.6"
+BASE_URL="https://github.com/microsoft/pgsql-tools/releases/download/v${VERSION}"
+
+declare -A ARCHES=(
+  ["x86_64-linux"]="linux-x64"
+  ["aarch64-linux"]="linux-arm64"
+  ["x86_64-darwin"]="osx-x86"
+  ["aarch64-darwin"]="osx-arm64"
+)
+
+declare -A HASHES
+
+for SYSTEM in "${!ARCHES[@]}"; do
+  ARCH="${ARCHES[$SYSTEM]}"
+  URL="${BASE_URL}/pgsqltoolsservice-${ARCH}.tar.gz"
+
+  echo "Fetching for ${SYSTEM}..."
+  HASH=$(nix-prefetch-url "$URL")
+  echo "  hash = '$HASH'"
+  HASHES["$SYSTEM"]="$HASH"
+done
+
+echo
+echo "sha256 = selectSystem {"
+for SYSTEM in "${!ARCHES[@]}"; do
+  echo "  ${SYSTEM} = \"${HASHES[$SYSTEM]}\";"
+done
+echo "};"
diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
new file mode 100644
index 000000000000..d117db4d0545
--- /dev/null
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pgsql-tools";
+  version = "2.0.6";
+
+  src =
+    let
+      selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
+      arch = selectSystem {
+        x86_64-linux = "linux-x64";
+        aarch64-linux = "linux-arm64";
+        x86_64-darwin = "osx-x86";
+        aarch64-darwin = "osx-arm64";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/microsoft/pgsql-tools/releases/download/v${version}/pgsqltoolsservice-${arch}.tar.gz";
+
+      # When updating to a new version, use the ./fetch_hashes.sh script to calculate the hash for each architecture
+      sha256 = selectSystem {
+        aarch64-linux = "1vai84yqk34rkbddczvfr3m1g8d7hhcdigm4rk6zff4zhq133k4r";
+        x86_64-linux = "101504x7lc98kfmzfp7mna48qcsf5df77f5y28asgnwysb1jjvq1";
+        x86_64-darwin = "1340ni7c7gd7vix3s7pwv6spggvj603alqi3zsm5r97qb32qk41i";
+        aarch64-darwin = "1c6pnbxvgn84i724c4812rfqsnk0skmn0v395mmbz5w8qlixll8s";
+      };
+    };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ossdbtoolsservice_main $out/bin/
+    cp -r _internal $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/microsoft/pgsql-tools";
+    description = "PostgreSQL tools service is a backend service for PostgreSQL server tools, offering features such as connection management, query execution with result set handling, and language service support via the VS Code protocol.";
+    changelog = "https://github.com/microsoft/pgsql-tools/releases";
+    license = with licenses; [ mit ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with maintainers; [ rutgerdj ];
+    mainProgram = "ossdbtoolsservice_main";
+  };
+}
