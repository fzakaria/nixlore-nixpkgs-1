From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: move to by-name
Date: Sun, 10 Nov 2024 22:30:42 +0000
Message-ID: <355086.patch.3a5902323ec1@nixpkgs.nixlore.dev>
In-Reply-To: <355086@nixpkgs.nixlore.dev>
References: <355086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355086/commits/3a5902323ec1024cbfc1203beefdb6617027b996
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invidious/package.nix   | 133 ++++++++++++++++++++++++
 pkgs/by-name/in/invidious/shards.nix    |  67 ++++++++++++
 pkgs/by-name/in/invidious/update.sh     |  71 +++++++++++++
 pkgs/by-name/in/invidious/versions.json |  11 ++
 pkgs/by-name/in/invidious/videojs.nix   |  22 ++++
 pkgs/by-name/in/invidious/videojs.sh    |   9 ++
 pkgs/servers/invidious/default.nix      | 133 ------------------------
 pkgs/servers/invidious/shards.nix       |  67 ------------
 pkgs/servers/invidious/update.sh        |  71 -------------
 pkgs/servers/invidious/versions.json    |  11 --
 pkgs/servers/invidious/videojs.nix      |  22 ----
 pkgs/servers/invidious/videojs.sh       |   9 --
 pkgs/top-level/all-packages.nix         |   2 -
 13 files changed, 313 insertions(+), 315 deletions(-)
 create mode 100644 pkgs/by-name/in/invidious/package.nix
 create mode 100644 pkgs/by-name/in/invidious/shards.nix
 create mode 100755 pkgs/by-name/in/invidious/update.sh
 create mode 100644 pkgs/by-name/in/invidious/versions.json
 create mode 100644 pkgs/by-name/in/invidious/videojs.nix
 create mode 100644 pkgs/by-name/in/invidious/videojs.sh
 delete mode 100644 pkgs/servers/invidious/default.nix
 delete mode 100644 pkgs/servers/invidious/shards.nix
 delete mode 100755 pkgs/servers/invidious/update.sh
 delete mode 100644 pkgs/servers/invidious/versions.json
 delete mode 100644 pkgs/servers/invidious/videojs.nix
 delete mode 100644 pkgs/servers/invidious/videojs.sh

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
new file mode 100644
index 000000000000..a52d431a1ce9
--- /dev/null
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -0,0 +1,133 @@
+{ lib
+, callPackage
+, crystal
+, fetchFromGitHub
+, librsvg
+, pkg-config
+, libxml2
+, openssl
+, shards
+, sqlite
+, nixosTests
+
+  # All versions, revisions, and checksums are stored in ./versions.json.
+  # The update process is the following:
+  #   * pick the latest tag
+  #   * update .invidious.version, .invidious.date, .invidious.commit and .invidious.hash
+  #   * prefetch the videojs dependencies with scripts/fetch-player-dependencies.cr
+  #     and update .videojs.hash (they are normally fetched during build
+  #     but nix's sandboxing does not allow that)
+  #   * if shard.lock changed
+  #     * recreate shards.nix by running crystal2nix
+, versions ? lib.importJSON ./versions.json
+}:
+let
+  # normally video.js is downloaded at build time
+  videojs = callPackage ./videojs.nix { inherit versions; };
+in
+crystal.buildCrystalPackage rec {
+  pname = "invidious";
+  inherit (versions.invidious) version;
+
+  src = fetchFromGitHub {
+    owner = "iv-org";
+    repo = "invidious";
+    fetchSubmodules = true;
+    rev = versions.invidious.rev or "v${version}";
+    inherit (versions.invidious) hash;
+  };
+
+  postPatch =
+    let
+      # Replacing by the value (templates) of the variables ensures that building
+      # fails if upstream changes the way the metadata is formatted.
+      branchTemplate = ''{{ "#{`git branch | sed -n '/* /s///p'`.strip}" }}'';
+      commitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit`.strip}" }}'';
+      versionTemplate = ''{{ "#{`git log -1 --format=%ci | awk '{print $1}' | sed s/-/./g`.strip}" }}'';
+      # This always uses the latest commit which invalidates the cache even if
+      # the assets were not changed
+      assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
+
+      inherit (versions.invidious) commit date;
+    in
+    ''
+      for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
+
+      # Use the version metadata from the derivation instead of using git at
+      # build-time
+      substituteInPlace src/invidious.cr \
+          --replace-fail ${lib.escapeShellArg branchTemplate} '"master"' \
+          --replace-fail ${lib.escapeShellArg commitTemplate} '"${commit}"' \
+          --replace-fail ${lib.escapeShellArg versionTemplate} '"${date}"' \
+          --replace-fail ${lib.escapeShellArg assetCommitTemplate} '"${commit}"'
+
+      # Patch the assets and locales paths to be absolute
+      substituteInPlace src/invidious.cr \
+          --replace-fail 'public_folder "assets"' 'public_folder "${placeholder "out"}/share/invidious/assets"'
+      substituteInPlace src/invidious/helpers/i18n.cr \
+          --replace-fail 'File.read("locales/' 'File.read("${placeholder "out"}/share/invidious/locales/'
+
+      # Reference sql initialisation/migration scripts by absolute path
+      substituteInPlace src/invidious/database/base.cr \
+            --replace-fail 'config/sql' '${placeholder "out"}/share/invidious/config/sql'
+
+      substituteInPlace src/invidious/user/captcha.cr \
+          --replace-fail 'Process.run(%(rsvg-convert' 'Process.run(%(${lib.getBin librsvg}/bin/rsvg-convert'
+    '';
+
+  nativeBuildInputs = [ pkg-config shards ];
+  buildInputs = [ libxml2 openssl sqlite ];
+
+  format = "crystal";
+  shardsFile = ./shards.nix;
+  crystalBinaries.invidious = {
+    src = "src/invidious.cr";
+    options = [
+      "--release"
+      "--progress"
+      "--verbose"
+      "--no-debug"
+      "-Dskip_videojs_download"
+    ];
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/invidious/config
+
+    # Copy static parts
+    cp -r assets locales $out/share/invidious
+    cp -r config/sql $out/share/invidious/config
+  '';
+
+  # Invidious tries to open and validate config/config.yml, even when
+  # running --help. This specifies a minimal configuration in an
+  # environment variable. Even though the database and hmac_key are
+  # bogus, --help still works.
+  installCheckPhase = ''
+    export INVIDIOUS_CONFIG="$(cat <<EOF
+    database_url: sqlite3:///dev/null
+    hmac_key: "this-is-required"
+    EOF
+    )"
+    $out/bin/invidious --help
+    $out/bin/invidious --version
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) invidious; };
+    updateScript = ./update.sh;
+  };
+
+  meta = with lib; {
+    description = "Open source alternative front-end to YouTube";
+    mainProgram = "invidious";
+    homepage = "https://invidious.io/";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [
+      _999eagle
+      GaetanLepage
+      sbruder
+      pbsds
+    ];
+  };
+}
diff --git a/pkgs/by-name/in/invidious/shards.nix b/pkgs/by-name/in/invidious/shards.nix
new file mode 100644
index 000000000000..bdd058481148
--- /dev/null
+++ b/pkgs/by-name/in/invidious/shards.nix
@@ -0,0 +1,67 @@
+{
+  ameba = {
+    url = "https://github.com/crystal-ameba/ameba.git";
+    rev = "v1.6.1";
+    sha256 = "1qlgqpgycfxvvrfzih7b9ayb6fvkffz5aw0msbj70z2q7wvsq29p";
+  };
+  athena-negotiation = {
+    url = "https://github.com/athena-framework/negotiation.git";
+    rev = "v0.1.1";
+    sha256 = "1vkk59lqrxb0l8kyzs114i3c18zb2bdiah2xhazkk8q7x6fz4yzk";
+  };
+  backtracer = {
+    url = "https://github.com/sija/backtracer.cr.git";
+    rev = "v1.2.2";
+    sha256 = "1rknyylsi14m7i77x7c3138wdw27i4f6sd78m3srw851p47bwr20";
+  };
+  db = {
+    url = "https://github.com/crystal-lang/crystal-db.git";
+    rev = "v0.13.1";
+    sha256 = "02b79bdv5h460ay0vkpwi5q69b1qrm9z29z02p09xb03hijxskpd";
+  };
+  exception_page = {
+    url = "https://github.com/crystal-loot/exception_page.git";
+    rev = "v0.2.2";
+    sha256 = "1c8askb9b7621jjz5pjj6b8pdbhw3r1l3dym6swg1saspf5j3jwi";
+  };
+  http_proxy = {
+    url = "https://github.com/mamantoha/http_proxy.git";
+    rev = "v0.10.3";
+    sha256 = "1hgghjy611m9bbmq8drvzs30mymkq2s4d18lp19543qls58h80vs";
+  };
+  kemal = {
+    url = "https://github.com/kemalcr/kemal.git";
+    rev = "v1.1.2";
+    sha256 = "1149q4qw0zrws5asqqr4snrdi67xsmisdcq58zcrbgqgsxgly9d0";
+  };
+  kilt = {
+    url = "https://github.com/jeromegn/kilt.git";
+    rev = "v0.6.1";
+    sha256 = "0dpc15y9m8c5l9zdfif6jlf7zmkrlm9w4m2igi5xa22fdjwamwfp";
+  };
+  pg = {
+    url = "https://github.com/will/crystal-pg.git";
+    rev = "v0.28.0";
+    sha256 = "0g1kdpnz7sr7hpama0y3s70v5xjhi7jm2ypb1w503cfvr30qffpm";
+  };
+  protodec = {
+    url = "https://github.com/iv-org/protodec.git";
+    rev = "v0.1.5";
+    sha256 = "09cm36skv2mxqrlczp0j1g7cf8wsfdqr8q39nxyj3ggc3yadp8bc";
+  };
+  radix = {
+    url = "https://github.com/luislavena/radix.git";
+    rev = "v0.4.1";
+    sha256 = "1l08cydkdidq9yyil1wl240hvk41iycv04jrg6nx5mkvzw4z1bzg";
+  };
+  spectator = {
+    url = "https://github.com/icy-arctic-fox/spectator.git";
+    rev = "v0.10.6";
+    sha256 = "0w6mv1q44is2m19pyspkyiwm84h55nchsm4pp82gdbb0j9ylhckx";
+  };
+  sqlite3 = {
+    url = "https://github.com/crystal-lang/crystal-sqlite3.git";
+    rev = "v0.21.0";
+    sha256 = "1mhg59l6qgmf14zjrais0jfn1h5jj9j32fy7fb0gkp9zhpa7x6vs";
+  };
+}
diff --git a/pkgs/by-name/in/invidious/update.sh b/pkgs/by-name/in/invidious/update.sh
new file mode 100755
index 000000000000..a23cc7de0cfe
--- /dev/null
+++ b/pkgs/by-name/in/invidious/update.sh
@@ -0,0 +1,71 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl crystal crystal2nix jq git moreutils nix nix-prefetch pkg-config pcre gnugrep
+git_url='https://github.com/iv-org/invidious.git'
+git_branch='master'
+git_dir='/var/tmp/invidious.git'
+pkg='invidious'
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+info() {
+    if [ -t 2 ]; then
+        set -- '\033[32m%s\033[39m\n' "$@"
+    else
+        set -- '%s\n' "$@"
+    fi
+    printf "$@" >&2
+}
+
+json_get() {
+    jq -r "$1" < 'versions.json'
+}
+
+json_set() {
+    jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
+}
+
+old_version=$(json_get '.invidious.version')
+today=$(LANG=C date -u +'%Y-%m-%d')
+
+info "fetching $git_url..."
+if [ ! -d "$git_dir" ]; then
+    git init --initial-branch="$git_branch" "$git_dir"
+    git -C "$git_dir" remote add origin "$git_url"
+fi
+git -C "$git_dir" fetch origin --tags "$git_branch"
+
+new_tag="$(git -C "$git_dir" ls-remote --tags --sort=-committerdate origin | tail -n1 | grep -Po '(?<=refs/tags/).*')"
+new_version="${new_tag#v}"
+
+if [ "$new_version" = "$old_version" ]; then
+    info "$pkg is up-to-date."
+    exit
+fi
+
+info "updating to $new_tag"
+commit="$(git -C "$git_dir" rev-list "$new_tag" --max-count=1 --abbrev-commit)"
+date="$(git -C "$git_dir" log -1 --format=%cd --date=format:%Y.%m.%d "$commit")"
+json_set '.invidious.date' "$date"
+json_set '.invidious.commit' "$commit"
+json_set '.invidious.version' "$new_version"
+
+new_hash=$(nix-prefetch -I 'nixpkgs=../../../..' "$pkg")
+json_set '.invidious.hash' "$new_hash"
+
+# fetch video.js dependencies
+info "Running scripts/fetch-player-dependencies.cr..."
+git -C "$git_dir" reset --hard "$new_tag"
+(cd "$git_dir" && crystal run scripts/fetch-player-dependencies.cr -- --minified)
+rm -f "$git_dir/assets/videojs/.gitignore"
+videojs_new_hash=$(nix-hash --type sha256 --sri "$git_dir/assets/videojs")
+json_set '.videojs.hash' "$videojs_new_hash"
+
+if git -C "$git_dir" diff-tree --quiet "v${old_version}..${new_tag}" -- 'shard.lock'; then
+    info "shard.lock did not change since v$old_version."
+else
+    info "Updating shards.nix..."
+    (cd "$git_dir" && crystal2nix)
+    mv "$git_dir/shards.nix" .
+fi
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
new file mode 100644
index 000000000000..42094487b886
--- /dev/null
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -0,0 +1,11 @@
+{
+  "invidious": {
+    "hash": "sha256-O5Uv5Qat7Is/0gk0HVi8Hr2UPMLXQw7AwYnjOFaaTP8=",
+    "version": "2.20241110.0",
+    "date": "2024.11.10",
+    "commit": "5d2dd40b"
+  },
+  "videojs": {
+    "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
+  }
+}
diff --git a/pkgs/by-name/in/invidious/videojs.nix b/pkgs/by-name/in/invidious/videojs.nix
new file mode 100644
index 000000000000..dcd6e9e97cbf
--- /dev/null
+++ b/pkgs/by-name/in/invidious/videojs.nix
@@ -0,0 +1,22 @@
+{ stdenvNoCC
+, cacert
+, crystal
+, openssl
+, pkg-config
+, invidious
+, versions
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "videojs";
+
+  inherit (invidious) src;
+
+  builder = ./videojs.sh;
+
+  nativeBuildInputs = [ cacert crystal openssl pkg-config ];
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = versions.videojs.hash;
+}
diff --git a/pkgs/by-name/in/invidious/videojs.sh b/pkgs/by-name/in/invidious/videojs.sh
new file mode 100644
index 000000000000..31609db14eb3
--- /dev/null
+++ b/pkgs/by-name/in/invidious/videojs.sh
@@ -0,0 +1,9 @@
+source $stdenv/setup
+
+unpackPhase
+cd source
+# this helper downloads the videojs files and checks their checksums
+# against videojs-dependencies.yml so it should be pure
+crystal run scripts/fetch-player-dependencies.cr -- --minified
+rm -f assets/videojs/.gitignore
+mv assets/videojs "$out"
diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
deleted file mode 100644
index a52d431a1ce9..000000000000
--- a/pkgs/servers/invidious/default.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{ lib
-, callPackage
-, crystal
-, fetchFromGitHub
-, librsvg
-, pkg-config
-, libxml2
-, openssl
-, shards
-, sqlite
-, nixosTests
-
-  # All versions, revisions, and checksums are stored in ./versions.json.
-  # The update process is the following:
-  #   * pick the latest tag
-  #   * update .invidious.version, .invidious.date, .invidious.commit and .invidious.hash
-  #   * prefetch the videojs dependencies with scripts/fetch-player-dependencies.cr
-  #     and update .videojs.hash (they are normally fetched during build
-  #     but nix's sandboxing does not allow that)
-  #   * if shard.lock changed
-  #     * recreate shards.nix by running crystal2nix
-, versions ? lib.importJSON ./versions.json
-}:
-let
-  # normally video.js is downloaded at build time
-  videojs = callPackage ./videojs.nix { inherit versions; };
-in
-crystal.buildCrystalPackage rec {
-  pname = "invidious";
-  inherit (versions.invidious) version;
-
-  src = fetchFromGitHub {
-    owner = "iv-org";
-    repo = "invidious";
-    fetchSubmodules = true;
-    rev = versions.invidious.rev or "v${version}";
-    inherit (versions.invidious) hash;
-  };
-
-  postPatch =
-    let
-      # Replacing by the value (templates) of the variables ensures that building
-      # fails if upstream changes the way the metadata is formatted.
-      branchTemplate = ''{{ "#{`git branch | sed -n '/* /s///p'`.strip}" }}'';
-      commitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit`.strip}" }}'';
-      versionTemplate = ''{{ "#{`git log -1 --format=%ci | awk '{print $1}' | sed s/-/./g`.strip}" }}'';
-      # This always uses the latest commit which invalidates the cache even if
-      # the assets were not changed
-      assetCommitTemplate = ''{{ "#{`git rev-list HEAD --max-count=1 --abbrev-commit -- assets`.strip}" }}'';
-
-      inherit (versions.invidious) commit date;
-    in
-    ''
-      for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
-
-      # Use the version metadata from the derivation instead of using git at
-      # build-time
-      substituteInPlace src/invidious.cr \
-          --replace-fail ${lib.escapeShellArg branchTemplate} '"master"' \
-          --replace-fail ${lib.escapeShellArg commitTemplate} '"${commit}"' \
-          --replace-fail ${lib.escapeShellArg versionTemplate} '"${date}"' \
-          --replace-fail ${lib.escapeShellArg assetCommitTemplate} '"${commit}"'
-
-      # Patch the assets and locales paths to be absolute
-      substituteInPlace src/invidious.cr \
-          --replace-fail 'public_folder "assets"' 'public_folder "${placeholder "out"}/share/invidious/assets"'
-      substituteInPlace src/invidious/helpers/i18n.cr \
-          --replace-fail 'File.read("locales/' 'File.read("${placeholder "out"}/share/invidious/locales/'
-
-      # Reference sql initialisation/migration scripts by absolute path
-      substituteInPlace src/invidious/database/base.cr \
-            --replace-fail 'config/sql' '${placeholder "out"}/share/invidious/config/sql'
-
-      substituteInPlace src/invidious/user/captcha.cr \
-          --replace-fail 'Process.run(%(rsvg-convert' 'Process.run(%(${lib.getBin librsvg}/bin/rsvg-convert'
-    '';
-
-  nativeBuildInputs = [ pkg-config shards ];
-  buildInputs = [ libxml2 openssl sqlite ];
-
-  format = "crystal";
-  shardsFile = ./shards.nix;
-  crystalBinaries.invidious = {
-    src = "src/invidious.cr";
-    options = [
-      "--release"
-      "--progress"
-      "--verbose"
-      "--no-debug"
-      "-Dskip_videojs_download"
-    ];
-  };
-
-  postInstall = ''
-    mkdir -p $out/share/invidious/config
-
-    # Copy static parts
-    cp -r assets locales $out/share/invidious
-    cp -r config/sql $out/share/invidious/config
-  '';
-
-  # Invidious tries to open and validate config/config.yml, even when
-  # running --help. This specifies a minimal configuration in an
-  # environment variable. Even though the database and hmac_key are
-  # bogus, --help still works.
-  installCheckPhase = ''
-    export INVIDIOUS_CONFIG="$(cat <<EOF
-    database_url: sqlite3:///dev/null
-    hmac_key: "this-is-required"
-    EOF
-    )"
-    $out/bin/invidious --help
-    $out/bin/invidious --version
-  '';
-
-  passthru = {
-    tests = { inherit (nixosTests) invidious; };
-    updateScript = ./update.sh;
-  };
-
-  meta = with lib; {
-    description = "Open source alternative front-end to YouTube";
-    mainProgram = "invidious";
-    homepage = "https://invidious.io/";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [
-      _999eagle
-      GaetanLepage
-      sbruder
-      pbsds
-    ];
-  };
-}
diff --git a/pkgs/servers/invidious/shards.nix b/pkgs/servers/invidious/shards.nix
deleted file mode 100644
index bdd058481148..000000000000
--- a/pkgs/servers/invidious/shards.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  ameba = {
-    url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "v1.6.1";
-    sha256 = "1qlgqpgycfxvvrfzih7b9ayb6fvkffz5aw0msbj70z2q7wvsq29p";
-  };
-  athena-negotiation = {
-    url = "https://github.com/athena-framework/negotiation.git";
-    rev = "v0.1.1";
-    sha256 = "1vkk59lqrxb0l8kyzs114i3c18zb2bdiah2xhazkk8q7x6fz4yzk";
-  };
-  backtracer = {
-    url = "https://github.com/sija/backtracer.cr.git";
-    rev = "v1.2.2";
-    sha256 = "1rknyylsi14m7i77x7c3138wdw27i4f6sd78m3srw851p47bwr20";
-  };
-  db = {
-    url = "https://github.com/crystal-lang/crystal-db.git";
-    rev = "v0.13.1";
-    sha256 = "02b79bdv5h460ay0vkpwi5q69b1qrm9z29z02p09xb03hijxskpd";
-  };
-  exception_page = {
-    url = "https://github.com/crystal-loot/exception_page.git";
-    rev = "v0.2.2";
-    sha256 = "1c8askb9b7621jjz5pjj6b8pdbhw3r1l3dym6swg1saspf5j3jwi";
-  };
-  http_proxy = {
-    url = "https://github.com/mamantoha/http_proxy.git";
-    rev = "v0.10.3";
-    sha256 = "1hgghjy611m9bbmq8drvzs30mymkq2s4d18lp19543qls58h80vs";
-  };
-  kemal = {
-    url = "https://github.com/kemalcr/kemal.git";
-    rev = "v1.1.2";
-    sha256 = "1149q4qw0zrws5asqqr4snrdi67xsmisdcq58zcrbgqgsxgly9d0";
-  };
-  kilt = {
-    url = "https://github.com/jeromegn/kilt.git";
-    rev = "v0.6.1";
-    sha256 = "0dpc15y9m8c5l9zdfif6jlf7zmkrlm9w4m2igi5xa22fdjwamwfp";
-  };
-  pg = {
-    url = "https://github.com/will/crystal-pg.git";
-    rev = "v0.28.0";
-    sha256 = "0g1kdpnz7sr7hpama0y3s70v5xjhi7jm2ypb1w503cfvr30qffpm";
-  };
-  protodec = {
-    url = "https://github.com/iv-org/protodec.git";
-    rev = "v0.1.5";
-    sha256 = "09cm36skv2mxqrlczp0j1g7cf8wsfdqr8q39nxyj3ggc3yadp8bc";
-  };
-  radix = {
-    url = "https://github.com/luislavena/radix.git";
-    rev = "v0.4.1";
-    sha256 = "1l08cydkdidq9yyil1wl240hvk41iycv04jrg6nx5mkvzw4z1bzg";
-  };
-  spectator = {
-    url = "https://github.com/icy-arctic-fox/spectator.git";
-    rev = "v0.10.6";
-    sha256 = "0w6mv1q44is2m19pyspkyiwm84h55nchsm4pp82gdbb0j9ylhckx";
-  };
-  sqlite3 = {
-    url = "https://github.com/crystal-lang/crystal-sqlite3.git";
-    rev = "v0.21.0";
-    sha256 = "1mhg59l6qgmf14zjrais0jfn1h5jj9j32fy7fb0gkp9zhpa7x6vs";
-  };
-}
diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
deleted file mode 100755
index 848a6a9010ea..000000000000
--- a/pkgs/servers/invidious/update.sh
+++ /dev/null
@@ -1,71 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl crystal crystal2nix jq git moreutils nix nix-prefetch pkg-config pcre gnugrep
-git_url='https://github.com/iv-org/invidious.git'
-git_branch='master'
-git_dir='/var/tmp/invidious.git'
-pkg='invidious'
-
-set -euo pipefail
-
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-info() {
-    if [ -t 2 ]; then
-        set -- '\033[32m%s\033[39m\n' "$@"
-    else
-        set -- '%s\n' "$@"
-    fi
-    printf "$@" >&2
-}
-
-json_get() {
-    jq -r "$1" < 'versions.json'
-}
-
-json_set() {
-    jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
-}
-
-old_version=$(json_get '.invidious.version')
-today=$(LANG=C date -u +'%Y-%m-%d')
-
-info "fetching $git_url..."
-if [ ! -d "$git_dir" ]; then
-    git init --initial-branch="$git_branch" "$git_dir"
-    git -C "$git_dir" remote add origin "$git_url"
-fi
-git -C "$git_dir" fetch origin --tags "$git_branch"
-
-new_tag="$(git -C "$git_dir" ls-remote --tags --sort=-committerdate origin | tail -n1 | grep -Po '(?<=refs/tags/).*')"
-new_version="${new_tag#v}"
-
-if [ "$new_version" = "$old_version" ]; then
-    info "$pkg is up-to-date."
-    exit
-fi
-
-info "updating to $new_tag"
-commit="$(git -C "$git_dir" rev-list "$new_tag" --max-count=1 --abbrev-commit)"
-date="$(git -C "$git_dir" log -1 --format=%cd --date=format:%Y.%m.%d "$commit")"
-json_set '.invidious.date' "$date"
-json_set '.invidious.commit' "$commit"
-json_set '.invidious.version' "$new_version"
-
-new_hash=$(nix-prefetch -I 'nixpkgs=../../..' "$pkg")
-json_set '.invidious.hash' "$new_hash"
-
-# fetch video.js dependencies
-info "Running scripts/fetch-player-dependencies.cr..."
-git -C "$git_dir" reset --hard "$new_tag"
-(cd "$git_dir" && crystal run scripts/fetch-player-dependencies.cr -- --minified)
-rm -f "$git_dir/assets/videojs/.gitignore"
-videojs_new_hash=$(nix-hash --type sha256 --sri "$git_dir/assets/videojs")
-json_set '.videojs.hash' "$videojs_new_hash"
-
-if git -C "$git_dir" diff-tree --quiet "v${old_version}..${new_tag}" -- 'shard.lock'; then
-    info "shard.lock did not change since v$old_version."
-else
-    info "Updating shards.nix..."
-    (cd "$git_dir" && crystal2nix)
-    mv "$git_dir/shards.nix" .
-fi
diff --git a/pkgs/servers/invidious/versions.json b/pkgs/servers/invidious/versions.json
deleted file mode 100644
index 42094487b886..000000000000
--- a/pkgs/servers/invidious/versions.json
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  "invidious": {
-    "hash": "sha256-O5Uv5Qat7Is/0gk0HVi8Hr2UPMLXQw7AwYnjOFaaTP8=",
-    "version": "2.20241110.0",
-    "date": "2024.11.10",
-    "commit": "5d2dd40b"
-  },
-  "videojs": {
-    "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
-  }
-}
diff --git a/pkgs/servers/invidious/videojs.nix b/pkgs/servers/invidious/videojs.nix
deleted file mode 100644
index dcd6e9e97cbf..000000000000
--- a/pkgs/servers/invidious/videojs.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenvNoCC
-, cacert
-, crystal
-, openssl
-, pkg-config
-, invidious
-, versions
-}:
-
-stdenvNoCC.mkDerivation {
-  name = "videojs";
-
-  inherit (invidious) src;
-
-  builder = ./videojs.sh;
-
-  nativeBuildInputs = [ cacert crystal openssl pkg-config ];
-
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = versions.videojs.hash;
-}
diff --git a/pkgs/servers/invidious/videojs.sh b/pkgs/servers/invidious/videojs.sh
deleted file mode 100644
index 31609db14eb3..000000000000
--- a/pkgs/servers/invidious/videojs.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-source $stdenv/setup
-
-unpackPhase
-cd source
-# this helper downloads the videojs files and checks their checksums
-# against videojs-dependencies.yml so it should be pure
-crystal run scripts/fetch-player-dependencies.cr -- --minified
-rm -f assets/videojs/.gitignore
-mv assets/videojs "$out"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdeeb4ed343c..1c64c52d8c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3995,8 +3995,6 @@ with pkgs;
 
   internetarchive = with python3Packages; toPythonApplication internetarchive;
 
-  invidious = callPackage ../servers/invidious { };
-
   iocextract = with python3Packages; toPythonApplication iocextract;
 
   iocsearcher = with python3Packages; toPythonApplication iocsearcher;
