From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nautilus-typeahead: init at 46.2
Date: Mon, 19 Aug 2024 10:03:37 +0000
Message-ID: <335779.patch.fb88148e069e@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779/commits/fb88148e069ec14b80f83a7a85811c43f1cfbd73
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AUR package: https://aur.archlinux.org/packages/nautilus-typeahead

This package provides a popular variant of the Nautilus file browser
that restores the removed "typeahead"-find feature.

In newer versions of Nautilus, typing in the files view will trigger a
recursive search under the current directory, which may be rather slow
and unintuitive. `nautilus-typeahead` restores the traditional behavior,
where typing simply focuses on a matching file under the current view.

This package is an unofficial fork of the official GNOME Nautilus app,
published in the Arch User Repository (AUR). To maximize coherence and
auditability, we first generate a human-readable patch against the
official source, and then apply the patch by overriding the official
nautilus package in nixpkgs. More specially,

- `patch.nix` is a derivation to generate a small, human-readable patch
  between the nixpkgs nautilus source and the AUR fork.
- `package.nix` applies the patch to the official source by overriding
  the `nautilus` derivation.
- `update.sh` is used as `passthru.updateScript` to automate the update
  process.

As an unofficial package, `nautilus-typeahead` is obviously prone to
breakages due to upstream API changes. I have hence set myself as the
sole maintainer of this package. In particular, gnome and nautilus
maintainers need not be responsible for possible (likely) future
breakages of this package. However, due to its popularity, I do believe
it would be nice to have it in nixpkgs.
---
 .../by-name/na/nautilus-typeahead/package.nix | 29 +++++++
 pkgs/by-name/na/nautilus-typeahead/patch.nix  | 45 ++++++++++
 pkgs/by-name/na/nautilus-typeahead/update.sh  | 84 +++++++++++++++++++
 3 files changed, 158 insertions(+)
 create mode 100644 pkgs/by-name/na/nautilus-typeahead/package.nix
 create mode 100644 pkgs/by-name/na/nautilus-typeahead/patch.nix
 create mode 100755 pkgs/by-name/na/nautilus-typeahead/update.sh

diff --git a/pkgs/by-name/na/nautilus-typeahead/package.nix b/pkgs/by-name/na/nautilus-typeahead/package.nix
new file mode 100644
index 000000000000..acc8b93d69a6
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-typeahead/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  nautilus,
+  callPackage,
+}:
+
+nautilus.overrideAttrs (
+  finalAttrs:
+  _prevAttrs@{
+    patches ? [ ],
+    passthru ? { },
+    meta ? { },
+    ...
+  }:
+  {
+    pname = "nautilus-typeahead";
+    passthru = passthru // {
+      updateScript = ./update.sh;
+      typeaheadPatch = (callPackage ./patch.nix { });
+    };
+
+    patches = [ finalAttrs.passthru.typeaheadPatch ] ++ patches;
+
+    meta = meta // {
+      description = meta.description + " - patched to bring back 'typeahead find'";
+      maintainers = with lib.maintainers; [ bryango ];
+    };
+  }
+)
diff --git a/pkgs/by-name/na/nautilus-typeahead/patch.nix b/pkgs/by-name/na/nautilus-typeahead/patch.nix
new file mode 100644
index 000000000000..4437b77878b6
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-typeahead/patch.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  git,
+  cacert,
+  nautilus,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+
+  pname = "nautilus-typeahead";
+  version = "46.1-1"; # labeled by the AUR package version
+  rev = "f5f593bf36c41756a29d5112a10cf7ec70b8eafb";
+  outputHash = "sha256-z+JX8z/NCrGeizghYfLMpoXCoSjnUzRKjM7vVA1J/zM=";
+
+  name = "${finalAttrs.pname}-${finalAttrs.version}.patch";
+
+  nativeBuildInputs = [ git ];
+  env.GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  buildCommand = ''
+    set -x
+
+    git clone --filter=blob:none --single-branch \
+      https://gitlab.gnome.org/albertvaka/nautilus.git
+
+    cd nautilus
+    git fetch origin "${finalAttrs.rev}"
+    git remote add upstream \
+      https://gitlab.gnome.org/GNOME/nautilus.git
+
+    git fetch --filter=blob:none --tags upstream
+    git format-patch "${nautilus.version}".."${finalAttrs.rev}" --output="$out"
+
+    set +x
+  '';
+
+  meta = {
+    description = "AUR patch for the nautilus-typeahead package";
+    homepage = "https://aur.archlinux.org/packages/nautilus-typeahead";
+    changelog = "https://gitlab.gnome.org/albertvaka/nautilus/-/compare/${nautilus.version}...${finalAttrs.rev}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ bryango ];
+  };
+
+})
diff --git a/pkgs/by-name/na/nautilus-typeahead/update.sh b/pkgs/by-name/na/nautilus-typeahead/update.sh
new file mode 100755
index 000000000000..bb664e00fdb5
--- /dev/null
+++ b/pkgs/by-name/na/nautilus-typeahead/update.sh
@@ -0,0 +1,84 @@
+#! /usr/bin/env nix-shell
+#! nix-shell --pure -i bash --packages cacert git pacman nix
+# shellcheck shell=bash
+##
+## Automatic `updateScript` for `patch.nix` of `nautilus-typeahead`
+##
+## Available flag:
+##   `--dry-run`: do not write to the actual file, only print to stdout
+##
+
+set -eo pipefail
+set -x
+
+REGEX_REV='[a-f0-9]+'
+
+init_dir=$(realpath "$(dirname "$0")")
+tmp_dir=$(mktemp -d)
+cd "$tmp_dir"
+
+git clone --filter=blob:none https://aur.archlinux.org/nautilus-typeahead.git
+cd nautilus-typeahead
+
+## pacman's `makepkg` generates normalized source info
+## from the package definitions
+makepkg --printsrcinfo > .SRCINFO
+
+read_src_info() {
+  local key=$1
+  sed --silent -E s/$'\t'"$key = (.*)$/\1/p" .SRCINFO
+}
+pkgver=$(read_src_info pkgver | head -1)
+pkgrel=$(read_src_info pkgrel | head -1)
+
+version="$pkgver-$pkgrel"
+rev=$(read_src_info source \
+  | sed --silent -E "s|.*albertvaka/nautilus.*commit=($REGEX_REV)$|\1|p" \
+  | head -1)
+
+rm -rf "$tmp_dir"
+cd "$init_dir"
+
+new_file=$(sed -E "
+  s/(^\s*version\s*=\s*\")(.*)(\".*)$/\1$version\3/;
+  s/(^\s*rev\s*=\s*\")($REGEX_REV)(\".*)$/\1$rev\3/;
+  s/(^\s*outputHash\s*=)(.*)$/\1 lib.fakeHash;/;
+" patch.nix)
+
+set +x -v
+
+package_expr() {
+  local pkg=$1
+  echo "with import <nixpkgs> {}; callPackage ($pkg) {}"
+}
+package=$(package_expr "$new_file")
+
+test_instantiate() {
+  nix-instantiate --eval --expr "$package" --attr "$@"
+}
+[[ $(test_instantiate "version") == "\"$version\"" ]]
+[[ $(test_instantiate "rev") == "\"$rev\"" ]]
+
+test_build=$(nix-build --expr "$package" 2>&1 || true)
+echo "$test_build" >&2
+
+set +v
+outputHash=$(
+  sed --silent -E 's/.*got:\s*(sha256-.*=)\s*$/\1/p' <<< "$test_build" \
+  | head -1
+)
+echo "outputHash: $outputHash" >&2
+
+hashed_file=$(sed -E "
+  s|(^\s*outputHash\s*=)(.*)$|\1 \"$outputHash\";|
+" <<< "$new_file")
+## ^ note that here we must use `s|..|..|` instead of `s/../../`
+## because "$outputHash" may contain `/`
+
+nix-build --expr "$(package_expr "$hashed_file")" --no-out-link
+
+if [[ "$1" == "--dry-run" ]]; then
+  echo "$hashed_file"
+else
+  echo "$hashed_file" > patch.nix
+fi
