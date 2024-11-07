From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] rust-analyzer: move to by-name
Date: Thu, 07 Nov 2024 19:38:18 +0000
Message-ID: <354304.patch.66689ef54578@nixpkgs.nixlore.dev>
In-Reply-To: <354304@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304/commits/66689ef5457880594990b771dc346b5b987c2baa
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ru/rust-analyzer-unwrapped/wrapper.nix    | 21 -------------------
 pkgs/by-name/ru/rust-analyzer/package.nix     | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 21 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix
 create mode 100644 pkgs/by-name/ru/rust-analyzer/package.nix

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix
deleted file mode 100644
index cfd03a62a601..000000000000
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  rustPlatform,
-  runCommand,
-  makeWrapper,
-  rust-analyzer-unwrapped,
-  pname ? "rust-analyzer",
-  version ? rust-analyzer-unwrapped.version,
-  # Use name from `RUST_SRC_PATH`
-  rustSrc ? rustPlatform.rustLibSrc,
-}:
-runCommand "${pname}-${version}"
-  {
-    inherit pname version;
-    inherit (rust-analyzer-unwrapped) src meta;
-    nativeBuildInputs = [ makeWrapper ];
-  }
-  ''
-    mkdir -p $out/bin
-    makeWrapper ${rust-analyzer-unwrapped}/bin/rust-analyzer $out/bin/rust-analyzer \
-      --set-default RUST_SRC_PATH "${rustSrc}"
-  ''
diff --git a/pkgs/by-name/ru/rust-analyzer/package.nix b/pkgs/by-name/ru/rust-analyzer/package.nix
new file mode 100644
index 000000000000..cfd03a62a601
--- /dev/null
+++ b/pkgs/by-name/ru/rust-analyzer/package.nix
@@ -0,0 +1,21 @@
+{
+  rustPlatform,
+  runCommand,
+  makeWrapper,
+  rust-analyzer-unwrapped,
+  pname ? "rust-analyzer",
+  version ? rust-analyzer-unwrapped.version,
+  # Use name from `RUST_SRC_PATH`
+  rustSrc ? rustPlatform.rustLibSrc,
+}:
+runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+    inherit (rust-analyzer-unwrapped) src meta;
+    nativeBuildInputs = [ makeWrapper ];
+  }
+  ''
+    mkdir -p $out/bin
+    makeWrapper ${rust-analyzer-unwrapped}/bin/rust-analyzer $out/bin/rust-analyzer \
+      --set-default RUST_SRC_PATH "${rustSrc}"
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a70c46b10798..884e84b89067 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7081,7 +7081,6 @@ with pkgs;
   opensyclWithRocm = opensycl.override { rocmSupport = true; };
 
   rustfmt = rustPackages.rustfmt;
-  rust-analyzer = callPackage ../by-name/ru/rust-analyzer-unwrapped/wrapper.nix { };
   rust-bindgen-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped.nix { };
   rust-bindgen = callPackage ../development/tools/rust/bindgen { };
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
