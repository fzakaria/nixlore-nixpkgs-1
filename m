From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nautilus-typeahead: make patch generation robust
Date: Mon, 19 Aug 2024 10:03:38 +0000
Message-ID: <335779.patch.d8fc8beb9850@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779/commits/d8fc8beb985099cffe2737837db4d8be165c6a29
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Generate patch against the upstream `pkgver`,
  instead of the nixpkgs `nautilus.version`

- Specify `--no-signature` for `git format-patch`,
  such that the output is stable against `git` version updates
---
 pkgs/by-name/na/nautilus-typeahead/patch.nix | 11 ++++++-----
 pkgs/by-name/na/nautilus-typeahead/update.sh |  7 ++++---
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/na/nautilus-typeahead/patch.nix b/pkgs/by-name/na/nautilus-typeahead/patch.nix
index 4437b77878b6..492de594d63d 100644
--- a/pkgs/by-name/na/nautilus-typeahead/patch.nix
+++ b/pkgs/by-name/na/nautilus-typeahead/patch.nix
@@ -3,15 +3,16 @@
   stdenvNoCC,
   git,
   cacert,
-  nautilus,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
 
   pname = "nautilus-typeahead";
-  version = "46.1-1"; # labeled by the AUR package version
+  pkgver = "46.1"; # base nautilus version for the AUR patch, not necessary the same as nixpkgs `nautilus.version`
+  pkgrel = "1"; # revision number for the AUR package
+  version = "${finalAttrs.pkgver}-${finalAttrs.pkgrel}";
   rev = "f5f593bf36c41756a29d5112a10cf7ec70b8eafb";
-  outputHash = "sha256-z+JX8z/NCrGeizghYfLMpoXCoSjnUzRKjM7vVA1J/zM=";
+  outputHash = "sha256-bOPW7wRbEk+GMg29AKEGdlTyiYXg3r/tzTTYBkkK1r8=";
 
   name = "${finalAttrs.pname}-${finalAttrs.version}.patch";
 
@@ -29,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       https://gitlab.gnome.org/GNOME/nautilus.git
 
     git fetch --filter=blob:none --tags upstream
-    git format-patch "${nautilus.version}".."${finalAttrs.rev}" --output="$out"
+    git format-patch "${finalAttrs.pkgver}".."${finalAttrs.rev}" --no-signature --output="$out"
 
     set +x
   '';
@@ -37,7 +38,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "AUR patch for the nautilus-typeahead package";
     homepage = "https://aur.archlinux.org/packages/nautilus-typeahead";
-    changelog = "https://gitlab.gnome.org/albertvaka/nautilus/-/compare/${nautilus.version}...${finalAttrs.rev}";
+    changelog = "https://gitlab.gnome.org/albertvaka/nautilus/-/compare/${finalAttrs.pkgver}...${finalAttrs.rev}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ bryango ];
   };
diff --git a/pkgs/by-name/na/nautilus-typeahead/update.sh b/pkgs/by-name/na/nautilus-typeahead/update.sh
index bb664e00fdb5..48c25d9cb9a7 100755
--- a/pkgs/by-name/na/nautilus-typeahead/update.sh
+++ b/pkgs/by-name/na/nautilus-typeahead/update.sh
@@ -31,7 +31,6 @@ read_src_info() {
 pkgver=$(read_src_info pkgver | head -1)
 pkgrel=$(read_src_info pkgrel | head -1)
 
-version="$pkgver-$pkgrel"
 rev=$(read_src_info source \
   | sed --silent -E "s|.*albertvaka/nautilus.*commit=($REGEX_REV)$|\1|p" \
   | head -1)
@@ -40,7 +39,8 @@ rm -rf "$tmp_dir"
 cd "$init_dir"
 
 new_file=$(sed -E "
-  s/(^\s*version\s*=\s*\")(.*)(\".*)$/\1$version\3/;
+  s/(^\s*pkgver\s*=\s*\")(.*)(\".*)$/\1$pkgver\3/;
+  s/(^\s*pkgrel\s*=\s*\")(.*)(\".*)$/\1$pkgrel\3/;
   s/(^\s*rev\s*=\s*\")($REGEX_REV)(\".*)$/\1$rev\3/;
   s/(^\s*outputHash\s*=)(.*)$/\1 lib.fakeHash;/;
 " patch.nix)
@@ -56,7 +56,8 @@ package=$(package_expr "$new_file")
 test_instantiate() {
   nix-instantiate --eval --expr "$package" --attr "$@"
 }
-[[ $(test_instantiate "version") == "\"$version\"" ]]
+[[ $(test_instantiate "pkgver") == "\"$pkgver\"" ]]
+[[ $(test_instantiate "pkgrel") == "\"$pkgrel\"" ]]
 [[ $(test_instantiate "rev") == "\"$rev\"" ]]
 
 test_build=$(nix-build --expr "$package" 2>&1 || true)
