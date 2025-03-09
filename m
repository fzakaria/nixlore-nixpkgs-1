From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vaults: 0.8.0 -> 0.9.0
Date: Sun, 09 Mar 2025 18:12:17 +0000
Message-ID: <388494.patch.3ae68895339e@nixpkgs.nixlore.dev>
In-Reply-To: <388494@nixpkgs.nixlore.dev>
References: <388494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388494/commits/3ae68895339e118b6264b9389a1fe9290537b25f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/va/vaults/not-found-flatpak-info.patch | 11 +++++++++++
 pkgs/by-name/va/vaults/package.nix                 | 14 ++++++++------
 2 files changed, 19 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/va/vaults/not-found-flatpak-info.patch

diff --git a/pkgs/by-name/va/vaults/not-found-flatpak-info.patch b/pkgs/by-name/va/vaults/not-found-flatpak-info.patch
new file mode 100644
index 000000000000..d1a9e0dd0079
--- /dev/null
+++ b/pkgs/by-name/va/vaults/not-found-flatpak-info.patch
@@ -0,0 +1,11 @@
+--- a/src/global_config_manager.rs
++++ b/src/global_config_manager.rs
+@@ -100,7 +100,7 @@
+         let object: Self = glib::Object::new();
+ 
+         *object.imp().flatpak_info.borrow_mut() =
+-            Ini::load_from_file("/.flatpak-info").expect("Could not load .flatpak-info");
++            Ini::load_from_file("/.flatpak-info").unwrap_or_else(|_| Ini::new());
+ 
+         match user_config_dir().as_os_str().to_str() {
+             Some(user_config_directory) => {
diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
index 84e57cada7f4..24e52a8e7bf6 100644
--- a/pkgs/by-name/va/vaults/package.nix
+++ b/pkgs/by-name/va/vaults/package.nix
@@ -1,7 +1,7 @@
 {
-  fetchFromGitHub,
   lib,
   stdenv,
+  fetchFromGitHub,
   appstream-glib,
   desktop-file-utils,
   meson,
@@ -22,21 +22,23 @@
 
 stdenv.mkDerivation rec {
   pname = "vaults";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "mpobaschnig";
-    repo = "Vaults";
-    rev = "v${version}";
-    hash = "sha256-USVP/7TNdpUNx1kDsCReGYIP8gHUeij2dqy8TR4R+CE=";
+    repo = "vaults";
+    tag = version;
+    hash = "sha256-PczDj6G05H6XbkMQBr4e1qgW5s8GswEA9f3BRxsAWv0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-93X2BCn6Ih2DqYJNvYvUCYrC1E6wpCT5X8Hyux/8mno=";
+    hash = "sha256-j0A6HlApV0l7LuB7ISHp+k/bSH5Icdv+aNQ9juCCO9I=";
   };
 
+  patches = [ ./not-found-flatpak-info.patch ];
+
   postPatch = ''
     patchShebangs build-aux
   '';
