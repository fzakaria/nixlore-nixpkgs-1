From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib25519: add update script
Date: Wed, 04 Sep 2024 16:44:40 +0000
Message-ID: <339581.patch.7af9f192c2f6@nixpkgs.nixlore.dev>
In-Reply-To: <339581@nixpkgs.nixlore.dev>
References: <339581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339581/commits/7af9f192c2f657de8c4e2eb947177cfb1b4fbf29
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix |  2 ++
 pkgs/by-name/li/lib25519/update.sh   | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100755 pkgs/by-name/li/lib25519/update.sh

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 90d377948f93..8e9b28be858a 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs scripts-build
   '';
 
+  passthru.updateScript = ./update.sh;
+
   # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
   # Pass the hostPlatform string
diff --git a/pkgs/by-name/li/lib25519/update.sh b/pkgs/by-name/li/lib25519/update.sh
new file mode 100755
index 000000000000..7d366810c762
--- /dev/null
+++ b/pkgs/by-name/li/lib25519/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl cacert nix common-updater-scripts --pure
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+# upstream doesn't use git, but has this file specifically for versioning
+version="$(curl https://lib25519.cr.yp.to/lib25519-latest-version.txt)"
+
+update-source-version lib25519 "$version"
