From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripasso-cursive: 0.7.0 -> 0.8.0-unstable-2026-07-27
Date: Fri, 11 Dec 2026 18:23:37 +0000
Message-ID: <600945.patch.1f6ea3b067c0@nixpkgs.nixlore.dev>
In-Reply-To: <600945@nixpkgs.nixlore.dev>
References: <600945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600945/commits/1f6ea3b067c068cbee2871b4ff35b9034ad96e6f
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ri/ripasso-cursive/fix-tests.patch        | 12 -------
 pkgs/by-name/ri/ripasso-cursive/package.nix   | 32 +++++++++++++------
 2 files changed, 22 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ri/ripasso-cursive/fix-tests.patch

diff --git a/pkgs/by-name/ri/ripasso-cursive/fix-tests.patch b/pkgs/by-name/ri/ripasso-cursive/fix-tests.patch
deleted file mode 100644
index dbb4b2dfd318..000000000000
--- a/pkgs/by-name/ri/ripasso-cursive/fix-tests.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/tests/test_helpers.rs b/src/tests/test_helpers.rs
-index 73e4175..d2ed70b 100644
---- a/src/tests/test_helpers.rs
-+++ b/src/tests/test_helpers.rs
-@@ -53,6 +53,7 @@ fn get_testres_path() -> PathBuf {
-     base_path.pop();
-     base_path.pop();
-     base_path.pop();
-+    base_path.pop();
-     base_path.push("testres");
- 
-     base_path
diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fb5e4b50300b..0605a7bbbda4 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -10,34 +10,37 @@
   pkg-config,
   python3,
   writableTmpDirAsHomeHook,
+  capnproto,
 
   # buildInputs
   libgpg-error,
   nettle,
   openssl,
   libxcb,
+  libgit2,
+  aws-lc,
+
+  # gtk GUI
+  gdk-pixbuf,
+  pango,
+  gtk4,
+  libadwaita,
 
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = "0.7.0";
+  version = "0.8.0-unstable-2026-07-27";
   pname = "ripasso-cursive";
 
   src = fetchFromGitHub {
     owner = "cortex";
     repo = "ripasso";
-    tag = "release-${finalAttrs.version}";
-    hash = "sha256-j98X/+UTea4lCtFfMpClnfcKlvxm4DpOujLc0xc3VUY=";
+    rev = "25f855dfc3232e6e2a641896b5f9773d76311004";
+    hash = "sha256-otWQwwLbh+OuVOrzGlzDed+z+KEhLDRQoZpG5hH4HCE=";
   };
 
-  cargoHash = "sha256-4/87+SOUXLoOxd3a4Kptxa98mh/BWlEhK55uu7+Jrec=";
-
-  patches = [
-    ./fix-tests.patch
-  ];
-
-  cargoBuildFlags = [ "-p ripasso-cursive" ];
+  cargoHash = "sha256-7LDncvj5jhH/69ghNCo2KzS4J6PHG82ks7ybPlHeL48=";
 
   nativeBuildInputs = [
     gpgme
@@ -46,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     python3
     rustPlatform.bindgenHook
     writableTmpDirAsHomeHook
+    capnproto
   ];
 
   buildInputs = [
@@ -54,6 +58,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nettle
     openssl
     libxcb
+    libgit2
+    aws-lc
+
+    # gtk GUI
+    gdk-pixbuf
+    pango
+    gtk4
+    libadwaita
   ];
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
