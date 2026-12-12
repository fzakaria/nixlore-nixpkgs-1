From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] teamviewer: 15.82.6 -> 15.84.7
Date: Sat, 12 Dec 2026 15:30:07 +0000
Message-ID: <601402.patch.615680babfae@nixpkgs.nixlore.dev>
In-Reply-To: <601402@nixpkgs.nixlore.dev>
References: <601402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601402/commits/615680babfae3f9af6ddb43d917a1cf23d645306
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f0c54e9bc9580cc998a1e1818362445cd649730)

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.4.11
---
 pkgs/by-name/te/teamviewer/package.nix        | 13 +++++--
 .../te/teamviewer/update-teamviewer.sh        | 34 +++++++++++--------
 2 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 3ebcd4c84c2a..ed64b291f76b 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -15,6 +15,8 @@
   libxtst,
   libsm,
   libxfixes,
+  libxkbfile,
+  libxshmfence,
   coreutils,
   libsForQt5,
   icu63,
@@ -30,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ];
-  version = "15.82.6";
+  version = "15.84.7";
 
   src =
     let
@@ -39,11 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-e4SVSyiOqRXcROnQUGrrcMYqFsG3uRnNGFqxHF8zRRI=";
+        hash = "sha256-k9y6KcCTCxzlsLM14OCBUPsuDaI/T5nCHENGwOzIF8o=";
       };
       aarch64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_arm64.deb";
-        hash = "sha256-o92OwxdK+CuKxm3zY15rXg29wZLxfAYWCP+UhAH6LMY=";
+        hash = "sha256-hXxVseYjJYd4NiRIIm1JOHy6WfK8cvmplANZBtT22vI=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -62,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     minizip
     icu63
     nss
+    libxkbfile
+    libxshmfence
   ];
 
   installPhase = ''
@@ -72,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
       $out/share/teamviewer/config \
       $out/share/teamviewer/tv_bin/script/{teamviewer_setup,teamviewerd.sysv,teamviewerd.service,teamviewerd.*.conf,tv-delayed-start.sh}
 
+    # The legacy wl-shell plugin needs libQt6WlShellIntegration.so.6, which TeamViewer omits.
+    rm "$out/share/teamviewer/tv_bin/RTlib/qt/plugins/wayland-shell-integration/libwl-shell-plugin.so"
+
     # Teamviewer packages its own qt library files. So do not use nixpkgs qt files. These will cause issues
     # See https://github.com/NixOS/nixpkgs/issues/321333
 
diff --git a/pkgs/by-name/te/teamviewer/update-teamviewer.sh b/pkgs/by-name/te/teamviewer/update-teamviewer.sh
index 732a44a30b7f..93375d8f884f 100755
--- a/pkgs/by-name/te/teamviewer/update-teamviewer.sh
+++ b/pkgs/by-name/te/teamviewer/update-teamviewer.sh
@@ -1,23 +1,29 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash curl gnugrep jq nix nix-prefetch nix-prefetch-scripts common-updater-scripts
+#!nix-shell -i bash -p bash common-updater-scripts coreutils curl gnused jq nix
+# shellcheck shell=bash
 
 set -euo pipefail
 
-current_version=$(nix eval --raw -f . teamviewer.version)
-latest_version=$(curl -s https://www.teamviewer.com/en-us/download/portal/linux/ | grep -oP 'Current version: <span data-dl-version-label>\K[0-9]+\.[0-9]+\.[0-9]+')
+latest_version=$(
+  curl --fail --silent --show-error --location \
+    https://linux.teamviewer.com/deb/dists/stable/main/binary-amd64/Packages |
+    sed -nE '/^Package: teamviewer$/,/^$/s/^Version: ([0-9]+\.[0-9]+\.[0-9]+)$/\1/p' |
+    sort -V | tail -n 1
+)
 
-echo "current version: $current_version"
-echo "latest version:  $latest_version"
+if [[ -z "$latest_version" ]]; then
+  echo "No TeamViewer version found in the stable Debian package index." >&2
+  exit 1
+fi
 
-if [[ "$latest_version" == "$current_version" ]]; then
-  echo "package is up-to-date"
+current_version=$(nix eval --raw -f . teamviewer.version)
+if [[ $(printf '%s\n' "$current_version" "$latest_version" | sort -V | tail -n 1) == "$current_version" ]]; then
+  echo "No newer TeamViewer version available."
   exit 0
 fi
 
-update-source-version teamviewer "$latest_version"
-
-systems=$(nix eval --json -f . teamviewer.meta.platforms | jq --raw-output '.[]')
-for system in $systems; do
-  hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw -f . teamviewer.src.url --system "$system")))
-  update-source-version teamviewer $latest_version $hash --system=$system --ignore-same-version --ignore-same-hash
-done
+download_url="https://dl.teamviewer.com/download/linux/version_${latest_version%%.*}x/teamviewer_${latest_version}"
+amd64_hash=$(nix store prefetch-file --json "${download_url}_amd64.deb" | jq -er '.hash')
+arm64_hash=$(nix store prefetch-file --json "${download_url}_arm64.deb" | jq -er '.hash')
+update-source-version teamviewer "$latest_version" "$amd64_hash" --system=x86_64-linux
+update-source-version teamviewer "$latest_version" "$arm64_hash" --system=aarch64-linux --ignore-same-version
