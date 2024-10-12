From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mihomo-party: add update script
Date: Sat, 12 Oct 2024 16:16:53 +0000
Message-ID: <348111.patch.c0a86a37e22c@nixpkgs.nixlore.dev>
In-Reply-To: <348111@nixpkgs.nixlore.dev>
References: <348111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348111/commits/c0a86a37e22c1005e915a3ac959fb601ca8f1e5a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 30 ++++++++++++++++++------
 pkgs/by-name/mi/mihomo-party/update.sh   | 23 ++++++++++++++++++
 2 files changed, 46 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/mi/mihomo-party/update.sh

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index 80df07cd6cb1..2a0d608d535e 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,15 +15,31 @@
   libGL,
 }:
 let
-  pname = "mihomo-party";
   version = "1.4.5";
-  src = fetchurl {
-    url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-amd64.deb";
-    hash = "sha256-O332nt2kgpDGY84S78Tx2PGUw1Pyj80ab2ZE3woYm4Y=";
-  };
+  src =
+    let
+      inherit (stdenv.hostPlatform) system;
+      selectSystem = attrs: attrs.${system} or (throw "Unsupported system: ${system}");
+      suffix = selectSystem {
+        x86_64-linux = "amd64";
+        aarch64-linux = "arm64";
+      };
+      hash = selectSystem {
+        x86_64-linux = "sha256-O332nt2kgpDGY84S78Tx2PGUw1Pyj80ab2ZE3woYm4Y=";
+        aarch64-linux = "sha256-RUKM1IcOazfLjzKJrfX5COcrrV+bI6bLTDJkE01KeSw=";
+      };
+    in
+    fetchurl {
+      url = "https://github.com/mihomo-party-org/mihomo-party/releases/download/v${version}/mihomo-party-linux-${version}-${suffix}.deb";
+      inherit hash;
+    };
 in
 stdenv.mkDerivation {
-  inherit pname version src;
+  inherit version src;
+
+  pname = "mihomo-party";
+
+  passthru.updateScript = ./update.sh;
 
   nativeBuildInputs = [
     dpkg
@@ -71,7 +87,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/mihomo-party-org/mihomo-party";
     mainProgram = "mihomo-party";
     platforms = with lib.platforms; linux ++ darwin;
-    broken = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64);
+    broken = stdenv.hostPlatform.isDarwin;
     license = lib.licenses.gpl3Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ aucub ];
diff --git a/pkgs/by-name/mi/mihomo-party/update.sh b/pkgs/by-name/mi/mihomo-party/update.sh
new file mode 100755
index 000000000000..6dacde73c500
--- /dev/null
+++ b/pkgs/by-name/mi/mihomo-party/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl coreutils jq common-updater-scripts
+
+latestTag=$(curl https://api.github.com/repos/mihomo-party-org/mihomo-party/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; mihomo-party.version" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+for i in \
+    "x86_64-linux amd64" \
+    "aarch64-linux arm64"; do
+    set -- $i
+    prefetch=$(nix-prefetch-url "https://github.com/mihomo-party-org/mihomo-party/releases/download/v$latestVersion/mihomo-party-linux-$latestVersion-$2.deb")
+    hash=$(nix hash convert --hash-algo sha256 --to sri $prefetch)
+    update-source-version mihomo-party $latestVersion $hash --system=$1 --ignore-same-version
+done
