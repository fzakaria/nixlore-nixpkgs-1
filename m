From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_{33,34}: fix build by adding patch to use adler2 lib
Date: Sun, 06 Apr 2025 17:38:37 +0000
Message-ID: <396606.patch.c22285ed1e57@nixpkgs.nixlore.dev>
In-Reply-To: <396606@nixpkgs.nixlore.dev>
References: <396606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396606/commits/c22285ed1e578dcc73678022f5c98458c131951f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/chromium/common.nix         |  3 ---
 .../chromium/patches/chromium-134-rust-adler2.patch | 13 -------------
 pkgs/development/tools/electron/common.nix          | 10 +++++++++-
 .../tools/electron/use-rust-adler2.patch            | 13 +++++++++++++
 4 files changed, 22 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-adler2.patch
 create mode 100644 pkgs/development/tools/electron/use-rust-adler2.patch

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 1c43346c1fb9..d4532106533f 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -520,9 +520,6 @@ let
           revert = true;
           hash = "sha256-PuinMLhJ2W4KPXI5K0ujw85ENTB1wG7Hv785SZ55xnY=";
         })
-      ]
-      ++ lib.optionals (chromiumVersionAtLeast "134" && lib.versionOlder rustcVersion "1.86") [
-        ./patches/chromium-134-rust-adler2.patch
       ];
 
     postPatch =
diff --git a/pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-adler2.patch b/pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-adler2.patch
deleted file mode 100644
index 3487954ec998..000000000000
--- a/pkgs/applications/networking/browsers/chromium/patches/chromium-134-rust-adler2.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/rust/std/BUILD.gn b/build/rust/std/BUILD.gn
-index 6b996aa1fe3865187d02c017e56c0918bcc9b8f4..68b085be200fa4f116aa709b9157c4d2efdf7d6a 100644
---- a/build/rust/std/BUILD.gn
-+++ b/build/rust/std/BUILD.gn
-@@ -89,7 +89,7 @@ if (toolchain_has_rust) {
-     # These are no longer present in the Windows toolchain.
-     stdlib_files += [
-       "addr2line",
--      "adler2",
-+      "adler",
-       "gimli",
-       "libc",
-       "memchr",
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 55a60ced7e65..532812c175bb 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -83,7 +83,15 @@ in
 
   src = null;
 
-  patches = base.patches;
+  patches =
+    base.patches
+    # Fix building with Rust 1.86+
+    # electron_33 and electron_34 use older chromium versions which expect rust
+    # to provide the older `adler` library instead of the newer `adler2` library
+    # This patch makes those older versions also use the new adler2 library
+    ++ lib.optionals (lib.versionOlder info.version "35") [
+      ./use-rust-adler2.patch
+    ];
 
   unpackPhase =
     ''
diff --git a/pkgs/development/tools/electron/use-rust-adler2.patch b/pkgs/development/tools/electron/use-rust-adler2.patch
new file mode 100644
index 000000000000..7a7bdacecd3d
--- /dev/null
+++ b/pkgs/development/tools/electron/use-rust-adler2.patch
@@ -0,0 +1,13 @@
+diff --git a/build/rust/std/BUILD.gn b/build/rust/std/BUILD.gn
+index 6b996aa1fe3865187d02c017e56c0918bcc9b8f4..68b085be200fa4f116aa709b9157c4d2efdf7d6a 100644
+--- a/build/rust/std/BUILD.gn
++++ b/build/rust/std/BUILD.gn
+@@ -89,7 +89,7 @@ if (toolchain_has_rust) {
+     # These are no longer present in the Windows toolchain.
+     stdlib_files += [
+       "addr2line",
+-      "adler",
++      "adler2",
+       "gimli",
+       "libc",
+       "memchr",
