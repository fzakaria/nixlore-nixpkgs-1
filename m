From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_085/100]_json-glib:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 11 Aug 2024 13:56:07 +0000
Message-ID: <333911.patch.092772ee6656@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/092772ee665630e170a11b43cc914ab7202deb4c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/json-glib/-/compare/1.9.2...1.10.0

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/development/libraries/json-glib/default.nix            | 4 ++--
 .../json-glib/meson-add-installed-tests-prefix-option.patch | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
index 8ce043cf02d4..1932f4736f9d 100644
--- a/pkgs/development/libraries/json-glib/default.nix
+++ b/pkgs/development/libraries/json-glib/default.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation rec {
   pname = "json-glib";
-  version = "1.9.2";
+  version = "1.10.0";
 
   outputs = [ "out" "dev" "installedTests" ]
     ++ lib.optional withIntrospection "devdoc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "j58E4ARb2oKv/UZO5XV5ZgD+KQFLgXOSo7cs6y0QxZU=";
+    sha256 = "G8qNZtlhBuzBR98xM7laW7eE8fpvFdBt18Go+0oQr3s=";
   };
 
   patches = [
diff --git a/pkgs/development/libraries/json-glib/meson-add-installed-tests-prefix-option.patch b/pkgs/development/libraries/json-glib/meson-add-installed-tests-prefix-option.patch
index 033ef2f30dbb..ae21471dd4c0 100644
--- a/pkgs/development/libraries/json-glib/meson-add-installed-tests-prefix-option.patch
+++ b/pkgs/development/libraries/json-glib/meson-add-installed-tests-prefix-option.patch
@@ -19,9 +19,9 @@ index 5a96998..383aa6c 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
 @@ -13,3 +13,6 @@ option('tests',
- option('nls',
-        type: 'feature', value: 'auto', yield: true,
-        description: 'Enable native language support (translations)')
+ option('installed_tests',
+        type: 'boolean', value: true,
+        description: 'Enable installed tests')
 +option('installed_test_prefix',
 +       description: 'Prefix for installed tests',
 +       type: 'string')
