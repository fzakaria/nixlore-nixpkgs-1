From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nextcloud{28,29}Packages: improve generation script
Date: Thu, 18 Jul 2024 12:57:40 +0000
Message-ID: <328171.patch.0fde477b80d0@nixpkgs.nixlore.dev>
In-Reply-To: <328171@nixpkgs.nixlore.dev>
References: <328171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328171/commits/0fde477b80d0686d821d728fe43a4a1b68d0438d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script can now be executed from an arbitrary location and doesn't
require Nix's experimental features to be enabled.
---
 pkgs/servers/nextcloud/packages/generate.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
index e2e6093652fe..3ae55d829bc4 100755
--- a/pkgs/servers/nextcloud/packages/generate.sh
+++ b/pkgs/servers/nextcloud/packages/generate.sh
@@ -1,11 +1,13 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../.. -i bash -p jq gnused curl
+#! nix-shell -i bash -p jq gnused curl
 
 set -e
 set -u
 set -o pipefail
 set -x
 
+cd $(dirname -- "${BASH_SOURCE[0]}")
+
 export NEXTCLOUD_VERSIONS=$(nix-instantiate --eval -E 'import ./nc-versions.nix {}' -A e)
 
 APPS=$(jq -r 'keys|.[]' nextcloud-apps.json | sed -z 's/\n/,/g;s/,$/\n/')
@@ -30,7 +32,7 @@ for v in ${NEXTCLOUD_VERSIONS//,/ }; do
             # Get all of our variables
             VERSION=$(jq -r ".[] | select(.id == \"${a}\") | .releases[0].version" "$APPS_PER_VERSION")
             URL=$(jq -r ".[] | select(.id == \"${a}\") | .releases[0].download" "$APPS_PER_VERSION")
-            HASH=$(nix store prefetch-file --json --hash-type sha256 --unpack "$URL" | jq -r .hash)
+            HASH=$(nix --extra-experimental-features nix-command store prefetch-file --json --hash-type sha256 --unpack "$URL" | jq -r .hash)
             HOMEPAGE=$(jq -r ".[] | select(.id == \"${a}\") | .website" "$APPS_PER_VERSION")
             DESCRIPTION=$(jq ".[] | select(.id == \"${a}\") | .translations.en.description" "$APPS_PER_VERSION")
             # Add all variables to the file
