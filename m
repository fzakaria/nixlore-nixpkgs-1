From: "Rafael Kraut" <14234815+RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mailpit: small refactor as suggested
Date: Wed, 03 Jul 2024 10:58:10 +0000
Message-ID: <324302.patch.7047c0331acc@nixpkgs.nixlore.dev>
In-Reply-To: <324302@nixpkgs.nixlore.dev>
References: <324302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324302/commits/7047c0331acc92e28d43d71e366de0264d5e65cf
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailpit/default.nix  | 14 +++++++-------
 pkgs/servers/mail/mailpit/source.nix   |  6 ++++++
 pkgs/servers/mail/mailpit/update.sh    |  6 +++---
 pkgs/servers/mail/mailpit/versions.nix |  6 ------
 4 files changed, 16 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/servers/mail/mailpit/source.nix
 delete mode 100644 pkgs/servers/mail/mailpit/versions.nix

diff --git a/pkgs/servers/mail/mailpit/default.nix b/pkgs/servers/mail/mailpit/default.nix
index 27640e2a6b0c..da62efd9f7a2 100644
--- a/pkgs/servers/mail/mailpit/default.nix
+++ b/pkgs/servers/mail/mailpit/default.nix
@@ -13,15 +13,17 @@
 }:
 
 let
-  versions = import ./versions.nix;
+  source = import ./source.nix;
 
-  version = versions.version;
+  inherit (source)
+    version
+    vendorHash;
 
   src = fetchFromGitHub {
     owner = "axllent";
     repo = "mailpit";
     rev = "v${version}";
-    hash = versions.hash;
+    hash = source.hash;
   };
 
   # Separate derivation, because if we mix this in buildGoModule, the separate
@@ -33,7 +35,7 @@ let
 
     npmDeps = fetchNpmDeps {
       inherit src;
-      hash = versions.npmDepsHash;
+      hash = source.npmDepsHash;
     };
 
     env = lib.optionalAttrs (stdenv.isDarwin && stdenv.isx86_64) {
@@ -62,9 +64,7 @@ in
 
 buildGoModule {
   pname = "mailpit";
-  inherit src version;
-
-  vendorHash = versions.vendorHash;
+  inherit src version vendorHash;
 
   CGO_ENABLED = 0;
 
diff --git a/pkgs/servers/mail/mailpit/source.nix b/pkgs/servers/mail/mailpit/source.nix
new file mode 100644
index 000000000000..d04d36e80489
--- /dev/null
+++ b/pkgs/servers/mail/mailpit/source.nix
@@ -0,0 +1,6 @@
+{
+  version = "1.15.1";
+  hash = "sha256-5QEn4sEZgtoFrVonZsAtvzhEkxYGDEWwhJOxqwWQJTk=";
+  npmDepsHash = "sha256-5F68ia2V8mw4iPAjSoz0b8z1lplWtAg98BgDXYOmMKs=";
+  vendorHash = "sha256-e2mlOwGDU5NlKZSstHMdTidSfhNeeY6cBgtW+W9nwV8=";
+}
diff --git a/pkgs/servers/mail/mailpit/update.sh b/pkgs/servers/mail/mailpit/update.sh
index 78df16834a60..979cd11cda8a 100755
--- a/pkgs/servers/mail/mailpit/update.sh
+++ b/pkgs/servers/mail/mailpit/update.sh
@@ -1,12 +1,12 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p nix coreutils curl jq nix-prefetch-git prefetch-npm-deps
 
-set -x -euo pipefail
+set -euo pipefail
 
 OWNER=axllent
 REPO=mailpit
 
-TARGET_TAG="$(curl https://api.github.com/repos/$OWNER/$REPO/releases/latest | jq -r '.tag_name')"
+TARGET_TAG="$(curl -L -s ${GITHUB_TOKEN:+-u ":${GITHUB_TOKEN}"} "https://api.github.com/repos/$OWNER/$REPO/releases/latest" | jq -r '.tag_name')"
 TARGET_VERSION="$(echo "$TARGET_TAG" | sed -e 's/^v//')"
 
 if [[ "$UPDATE_NIX_OLD_VERSION" == "$TARGET_VERSION" ]]; then
@@ -31,7 +31,7 @@ NIXPKGS_MAILPIT_PATH=$(cd $(dirname ${BASH_SOURCE[0]}); pwd -P)/
 VERSIONS_NIX="$NIXPKGS_MAILPIT_PATH/versions.nix"
 
 PREFETCH_JSON=$TMP/prefetch.json
-nix-prefetch-git --rev "$TARGET_TAG" --url https://github.com/$OWNER/$REPO > "$PREFETCH_JSON"
+nix-prefetch-git --rev "$TARGET_TAG" --url "https://github.com/$OWNER/$REPO" > "$PREFETCH_JSON"
 PREFETCH_HASH="$(jq '.hash' -r < "$PREFETCH_JSON")"
 PREFETCH_PATH="$(jq '.path' -r < "$PREFETCH_JSON")"
 NPM_DEPS_HASH="$(prefetch-npm-deps $PREFETCH_PATH/package-lock.json)"
diff --git a/pkgs/servers/mail/mailpit/versions.nix b/pkgs/servers/mail/mailpit/versions.nix
deleted file mode 100644
index d04d36e80489..000000000000
--- a/pkgs/servers/mail/mailpit/versions.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  version = "1.15.1";
-  hash = "sha256-5QEn4sEZgtoFrVonZsAtvzhEkxYGDEWwhJOxqwWQJTk=";
-  npmDepsHash = "sha256-5F68ia2V8mw4iPAjSoz0b8z1lplWtAg98BgDXYOmMKs=";
-  vendorHash = "sha256-e2mlOwGDU5NlKZSstHMdTidSfhNeeY6cBgtW+W9nwV8=";
-}
