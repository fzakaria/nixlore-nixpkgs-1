From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ejabberd: add updateScript
Date: Fri, 01 Nov 2024 05:29:22 +0000
Message-ID: <352790.patch.ae24a867db9d@nixpkgs.nixlore.dev>
In-Reply-To: <352790@nixpkgs.nixlore.dev>
References: <352790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352790/commits/ae24a867db9d45346db3a0249e71fc12d0becf0e
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix |  3 ++-
 pkgs/by-name/ej/ejabberd/update.sh   | 27 +++++++++++++++++++++++++++
 2 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/ej/ejabberd/update.sh

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index cee3ef9d13fc..e84b8268d373 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -73,7 +73,6 @@ let
   };
 
   allBeamDeps = import ./rebar-deps.nix {
-    # TODO(@chuangzhu) add updateScript
     inherit fetchHex fetchgit fetchFromGitHub;
     builder = lib.makeOverridable beamPackages.buildRebar3;
 
@@ -211,6 +210,8 @@ stdenv.mkDerivation (finalAttrs:{
     }"''}
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Open-source XMPP application server written in Erlang";
     mainProgram = "ejabberdctl";
diff --git a/pkgs/by-name/ej/ejabberd/update.sh b/pkgs/by-name/ej/ejabberd/update.sh
new file mode 100755
index 000000000000..af29359a58b3
--- /dev/null
+++ b/pkgs/by-name/ej/ejabberd/update.sh
@@ -0,0 +1,27 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts "rebar3WithPlugins {globalPlugins = [beamPackages.rebar3-nix];}" erlang autoconf automake nixfmt-rfc-style
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    https://api.github.com/repos/processone/ejabberd/releases/latest | jq -e -r .tag_name)
+old_version=$(nix-instantiate --eval -A ejabberd.version | jq -e -r)
+
+if [[ $version == "$old_version" ]]; then
+    echo "New version same as old version, nothing to do." >&2
+    exit 0
+fi
+
+update-source-version ejabberd "$version"
+
+sqlite=$(nix-build . -A sqlite.dev --no-link)
+rebardeps=$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")/rebar-deps.nix
+tmpdir=$(mktemp -d)
+cp -r $(nix-build . --no-out-link -A ejabberd.src)/. "$tmpdir"
+cd "$tmpdir"
+
+./autogen.sh
+./configure --enable-all --disable-elixir --with-sqlite3=$sqlite
+HOME=. rebar3 nix lock -o "$rebardeps"
+nixfmt "$rebardeps"
