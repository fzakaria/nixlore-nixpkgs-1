From: "Rodrigo Gryzinski" <contact@rogryza.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] linkding: init at 1.29.0
Date: Sun, 18 Feb 2024 14:49:03 +0000
Message-ID: <289760.patch.735d474eb167@nixpkgs.nixlore.dev>
In-Reply-To: <289760@nixpkgs.nixlore.dev>
References: <289760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289760/commits/735d474eb167be4d0552133c3f4bf05f8e1d1949
X-GitHub-Login: RoGryza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linkding/common.nix   |  22 ++++++
 pkgs/by-name/li/linkding/frontend.nix |  20 +++++
 pkgs/by-name/li/linkding/package.nix  | 103 ++++++++++++++++++++++++++
 pkgs/by-name/li/linkding/update.sh    |  42 +++++++++++
 4 files changed, 187 insertions(+)
 create mode 100644 pkgs/by-name/li/linkding/common.nix
 create mode 100644 pkgs/by-name/li/linkding/frontend.nix
 create mode 100644 pkgs/by-name/li/linkding/package.nix
 create mode 100755 pkgs/by-name/li/linkding/update.sh

diff --git a/pkgs/by-name/li/linkding/common.nix b/pkgs/by-name/li/linkding/common.nix
new file mode 100644
index 000000000000..2111b9ef7dcd
--- /dev/null
+++ b/pkgs/by-name/li/linkding/common.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub }:
+let
+  version = "v1.29.0";
+in
+{
+  inherit version;
+
+  npmDepsHash = "sha256-s+ZbAL+t+ABvrA3XXPSjlNmRZrwlWI4x9La2YByBI90=";
+
+  src = fetchFromGitHub {
+    owner = "sissbruecker";
+    repo = "linkding";
+    rev = version;
+    sha256 = "sha256-uhD6y7Oc2E+veuBtspgiJ/KdqGSLH7w7KIT6MiLOKL4=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/sissbruecker/linkding";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rogryza ];
+  };
+}
diff --git a/pkgs/by-name/li/linkding/frontend.nix b/pkgs/by-name/li/linkding/frontend.nix
new file mode 100644
index 000000000000..c0ded850ff9c
--- /dev/null
+++ b/pkgs/by-name/li/linkding/frontend.nix
@@ -0,0 +1,20 @@
+{ buildNpmPackage, callPackage }:
+let
+  common = callPackage ./common.nix { };
+in
+buildNpmPackage {
+  inherit (common) src version npmDepsHash;
+
+  pname = "linkding-frontend";
+
+  installPhase = ''
+    mkdir -p $out/bookmarks/static
+    cp -r node_modules/ $out/node_modules
+    cp -r bookmarks/static/bundle.js* $out/bookmarks/static/
+  '';
+
+  meta = common.meta // {
+    description = "Linkding frontend";
+  };
+}
+
diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
new file mode 100644
index 000000000000..b9c27d3ea043
--- /dev/null
+++ b/pkgs/by-name/li/linkding/package.nix
@@ -0,0 +1,103 @@
+{ callPackage
+, python3
+,
+}:
+let
+  python = python3;
+
+  common = callPackage ./common.nix { };
+
+  frontend = callPackage ./frontend.nix { };
+in
+python.pkgs.pythonPackages.buildPythonPackage {
+  pname = "linkding";
+
+  inherit (common) version src;
+
+  format = "other";
+
+  NODE_PATH = "${frontend}/node_modules";
+
+  propagatedBuildInputs = with python.pkgs; [
+    beautifulsoup4
+    bleach
+    bleach-allowlist
+    django
+    django-registration
+    django-sass-processor
+    django-widget-tweaks
+    djangorestframework
+    huey
+    markdown
+    mozilla-django-oidc
+    psycopg2
+    python-dateutil
+    pytz
+    requests
+    soupsieve
+    typing-extensions
+    waybackpy
+  ];
+
+  postPatch = ''
+    rm siteroot/settings/dev.py
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    ln -sf "${frontend}/node_modules/" node_modules
+    ln -sf "${frontend}/bookmarks/static/bundle.js" bookmarks/static/bundle.js
+    ln -sf "${frontend}/bookmarks/static/bundle.js.map" bookmarks/static/bundle.js.map
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Avoid dependency on django debug toolbar
+    export DEBUG=
+
+    mkdir -p data/favicons
+
+    ${python.pythonOnBuildForHost.interpreter} manage.py compilescss
+    ${python.pythonOnBuildForHost.interpreter} manage.py collectstatic --ignore=*.scss
+    ${python.pythonOnBuildForHost.interpreter} manage.py compilescss --delete-files
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r . $out/lib/linkding
+    chmod +x $out/lib/linkding/manage.py
+    makeWrapper $out/lib/linkding/manage.py $out/bin/linkding --prefix PYTHONPATH : "$PYTHONPATH"
+
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.pythonOnBuildForHost.interpreter} manage.py test
+
+    runHook postCheck
+  '';
+
+  passthru = {
+    inherit frontend python;
+
+    updateScript = ./update.sh;
+  };
+
+  meta =
+    common.meta
+    // {
+      description = ''
+        Self-hosted bookmark manager that is designed be to be minimal, fast, and easy to set up using Docker.
+      '';
+    };
+}
diff --git a/pkgs/by-name/li/linkding/update.sh b/pkgs/by-name/li/linkding/update.sh
new file mode 100755
index 000000000000..bd87b0c97d59
--- /dev/null
+++ b/pkgs/by-name/li/linkding/update.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=../../../../ -i bash -p nix wget prefetch-npm-deps nix-prefetch-github jq
+
+# shellcheck shell=bash
+
+if [ -n "$GITHUB_TOKEN" ]; then
+    TOKEN_ARGS=(--header "Authorization: token $GITHUB_TOKEN")
+fi
+
+if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
+    echo "Regenerates packaging data for the linkding package."
+    echo "Usage: $0 [git release tag]"
+    exit 1
+fi
+
+version="$1"
+
+set -euo pipefail
+
+if [ -z "$version" ]; then
+    version="$(wget -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/sissbruecker/linkding/releases?per_page=1" | jq -r '.[0].tag_name')"
+fi
+
+package_src="https://raw.githubusercontent.com/sissbruecker/linkding/$version"
+
+src_hash=$(nix-prefetch-github sissbruecker linkding --rev "${version}" | jq -r .hash)
+
+tmpdir=$(mktemp -d)
+trap 'rm -rf "$tmpdir"' EXIT
+
+pushd "$tmpdir"
+wget "${TOKEN_ARGS[@]}" "$package_src/package-lock.json"
+npm_hash=$(prefetch-npm-deps package-lock.json)
+popd
+
+# Use friendlier hashes
+src_hash=$(nix hash to-sri --type sha256 "$src_hash")
+npm_hash=$(nix hash to-sri --type sha256 "$npm_hash")
+
+sed -i -E -e "s#version = \".*\"#version = \"$version\"#" common.nix
+sed -i -E -e "s#sha256 = \".*\"#sha256 = \"$src_hash\"#" common.nix
+sed -i -E -e "s#npmDepsHash = \".*\"#npmDepsHash = \"$npm_hash\"#" common.nix
