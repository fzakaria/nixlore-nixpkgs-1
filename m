From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graphene-hardened-malloc: add updateScript
Date: Sat, 30 Nov 2024 15:45:32 +0000
Message-ID: <360468.patch.0771f98845a4@nixpkgs.nixlore.dev>
In-Reply-To: <360468@nixpkgs.nixlore.dev>
References: <360468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360468/commits/0771f98845a48171beaee2f6473b6e801898caed
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphene-hardened-malloc/package.nix |  1 +
 pkgs/by-name/gr/graphene-hardened-malloc/update.sh   | 10 ++++++++++
 2 files changed, 11 insertions(+)
 create mode 100755 pkgs/by-name/gr/graphene-hardened-malloc/update.sh

diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/package.nix b/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
index aca52d75dc5b..f4b51e7fd124 100644
--- a/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
+++ b/pkgs/by-name/gr/graphene-hardened-malloc/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   separateDebugInfo = true;
 
   passthru = {
+    updateScript = ./update.sh;
     ld-preload-tests = stdenv.mkDerivation {
       name = "${finalAttrs.pname}-ld-preload-tests";
       inherit (finalAttrs) src;
diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/update.sh b/pkgs/by-name/gr/graphene-hardened-malloc/update.sh
new file mode 100755
index 000000000000..67ca22cacb82
--- /dev/null
+++ b/pkgs/by-name/gr/graphene-hardened-malloc/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p bash cacert curl common-updater-scripts
+# shellcheck shell=bash
+set -eu -o pipefail
+
+host="https://releases.grapheneos.org"
+read -ra metadata <<< "$(curl -s "$host/caiman-stable")"
+version=${metadata[0]}
+
+update-source-version graphene-hardened-malloc "$version"
