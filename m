From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssdp: fix cross compilation
Date: Wed, 06 Nov 2024 23:45:19 +0000
Message-ID: <354106.patch.78fd66039ce5@nixpkgs.nixlore.dev>
In-Reply-To: <354106@nixpkgs.nixlore.dev>
References: <354106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354106/commits/78fd66039ce5cc688565a53533032f9b71e38c77
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gssdp's meson.build contains an unused dependency, whose presence breaks
cross compilation.
---
 pkgs/development/libraries/gssdp/1.6.nix         |  4 ++++
 pkgs/development/libraries/gssdp/default.nix     |  2 ++
 .../libraries/gssdp/fix-cross-1.6.patch          | 16 ++++++++++++++++
 pkgs/development/libraries/gssdp/fix-cross.patch | 15 +++++++++++++++
 4 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/gssdp/fix-cross-1.6.patch
 create mode 100644 pkgs/development/libraries/gssdp/fix-cross.patch

diff --git a/pkgs/development/libraries/gssdp/1.6.nix b/pkgs/development/libraries/gssdp/1.6.nix
index d52c90b41b91..5b25f61caaf5 100644
--- a/pkgs/development/libraries/gssdp/1.6.nix
+++ b/pkgs/development/libraries/gssdp/1.6.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     sha256 = "L+21r9sizxTVSYo5p3PKiXiKJQ/PcBGHg9+CHh8/NEY=";
   };
 
+  patches = [ ./fix-cross-1.6.patch ];
+
+  strictDeps = true;
+
   depsBuildBuild = [
     pkg-config
   ];
diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
index e353edd59333..6f204a09cdbc 100644
--- a/pkgs/development/libraries/gssdp/default.nix
+++ b/pkgs/development/libraries/gssdp/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     sha256 = "VySWVDV9PVGxQDFRaaJMBnHeeqUsb3XIxcmr1Ao1JSk=";
   };
 
+  patches  = [ ./fix-cross.patch ];
+
   strictDeps = true;
 
   depsBuildBuild = [
diff --git a/pkgs/development/libraries/gssdp/fix-cross-1.6.patch b/pkgs/development/libraries/gssdp/fix-cross-1.6.patch
new file mode 100644
index 000000000000..21f81bd3f8a4
--- /dev/null
+++ b/pkgs/development/libraries/gssdp/fix-cross-1.6.patch
@@ -0,0 +1,16 @@
+diff -Naur a/meson.build b/meson.build
+--- a/meson.build	2023-11-02 22:19:05.000000000 +0000
++++ b/meson.build	2024-11-06 21:03:00.492857007 +0000
+@@ -92,12 +92,6 @@
+ endif
+ 
+ 
+-gidocgen_dep = dependency('gi-docgen', version: '>= 2021.1',
+-                          fallback: ['gi-docgen', 'dummy_dep'],
+-                          native: true,
+-                          required: get_option('gtk_doc') and get_option('introspection')
+-                      )
+-
+ subdir('doc')
+ 
+ if get_option('examples')
diff --git a/pkgs/development/libraries/gssdp/fix-cross.patch b/pkgs/development/libraries/gssdp/fix-cross.patch
new file mode 100644
index 000000000000..2cc27730f2f6
--- /dev/null
+++ b/pkgs/development/libraries/gssdp/fix-cross.patch
@@ -0,0 +1,15 @@
+diff -Naur a/meson.build b/meson.build
+--- a/meson.build	2022-11-09 11:07:58.000000000 +0000
++++ b/meson.build	2024-11-06 20:56:42.381398948 +0000
+@@ -89,11 +89,6 @@
+ endif
+ 
+ 
+-gidocgen_dep = dependency('gi-docgen', version: '>= 2021.1',
+-                          fallback: ['gi-docgen', 'dummy_dep'],
+-                          required: get_option('gtk_doc') and get_option('introspection')
+-                      )
+-
+ if get_option('gtk_doc')
+   subdir('doc')
+ endif
