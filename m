From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-staging: 0.81.1 -> 0.82.0
Date: Tue, 29 Oct 2024 10:22:24 +0000
Message-ID: <352069.patch.18217ad908a0@nixpkgs.nixlore.dev>
In-Reply-To: <352069@nixpkgs.nixlore.dev>
References: <352069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352069/commits/18217ad908a0a7f85ccf35296b6bfd696d05e656
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-remove-get-version.patch             | 31 +++++++++++++++++++
 pkgs/by-name/do/dosbox-staging/package.nix    | 21 ++++++-------
 2 files changed, 40 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/do/dosbox-staging/0001-remove-get-version.patch

diff --git a/pkgs/by-name/do/dosbox-staging/0001-remove-get-version.patch b/pkgs/by-name/do/dosbox-staging/0001-remove-get-version.patch
new file mode 100644
index 000000000000..85c4fc7a93a9
--- /dev/null
+++ b/pkgs/by-name/do/dosbox-staging/0001-remove-get-version.patch
@@ -0,0 +1,31 @@
+diff --git a/meson.build b/meson.build
+index 84844242b..98187ad8c 100644
+--- a/meson.build
++++ b/meson.build
+@@ -1,10 +1,6 @@
+ project(
+     'dosbox-staging', 'c', 'cpp',
+ 
+-    version: run_command(
+-      meson.project_source_root() + '/scripts/get-version.sh',
+-      'version', check: true,
+-    ).stdout().strip(),
+ 
+     license: 'GPL-2.0-or-later',
+     meson_version: '>= 0.59.0',
+@@ -419,14 +415,10 @@ add_project_link_arguments(link_supported_arguments, language: 'cpp')
+ # The actual config.h file will be generated after interpreting
+ # all the build files in all the subdirs.
+ #
+-git_hash = run_command(
+-  './scripts/get-version.sh', 'hash', check: true,
+-).stdout().strip()
+ 
+ conf_data = configuration_data()
+ conf_data.set('version', meson.project_version())
+ conf_data.set('project_name', meson.project_name())
+-conf_data.set('git_hash', git_hash)
+ conf_data.set_quoted(
+     'CUSTOM_DATADIR',
+     get_option('prefix') / get_option('datadir'),
+
diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index d23466447ecc..83fd0fc65f1f 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
   SDL2,
-  SDL2_image,
   SDL2_net,
   alsa-lib,
   darwin,
   fetchFromGitHub,
-  fetchpatch,
   fluidsynth,
   gitUpdater,
   glib,
@@ -34,21 +32,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosbox-staging";
-  version = "0.81.1";
+  version = "0.82.0";
 
   src = fetchFromGitHub {
     owner = "dosbox-staging";
     repo = "dosbox-staging";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XGssEyX+AVv7/ixgGTRtPFjsUSX0FT0fhP+TXsFl2fY=";
+    hash = "sha256-raCVhG0GmNhLQviaVbD0hn2N9XaJqj2rbSFV6aMzjOg=";
   };
 
   patches = [
-    (fetchpatch {
-      name = "darwin-allow-bypass-wraps.patch";
-      url = "https://github.com/dosbox-staging/dosbox-staging/commit/9f0fc1dc762010e5f7471d01c504d817a066cae3.patch";
-      hash = "sha256-IzxRE1Vr+M8I5hdy80UwebjJ5R1IlH9ymaYgs6VwAO4=";
-    })
+    # get-version fails during the build, I don't know why but this works
+    ./0001-remove-get-version.patch
   ];
 
   nativeBuildInputs = [
@@ -62,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       SDL2
-      SDL2_image
       SDL2_net
       fluidsynth
       glib
@@ -90,10 +84,13 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     );
 
-  outputs = [ "out" "man" ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   postInstall = ''
-    install -Dm644 $src/contrib/linux/dosbox-staging.desktop $out/share/applications/
+    install -Dm644 $src/contrib/linux/org.dosbox-staging.dosbox-staging.desktop $out/share/applications/
   '';
 
   # Rename binary, add a wrapper, and copy manual to avoid conflict with
