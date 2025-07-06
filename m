From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] python313Packages.polars: fix build with Rust 1.88.0
Date: Sun, 06 Jul 2025 09:22:19 +0000
Message-ID: <422890.patch.55b0d38442aa@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/55b0d38442aac04f892f03b6a53cd9bb4c6cfc1c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polars/avx512.patch            | 15 +++++++++++++++
 .../development/python-modules/polars/default.nix |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/python-modules/polars/avx512.patch

diff --git a/pkgs/development/python-modules/polars/avx512.patch b/pkgs/development/python-modules/polars/avx512.patch
new file mode 100644
index 000000000000..5a4d5ecc9530
--- /dev/null
+++ b/pkgs/development/python-modules/polars/avx512.patch
@@ -0,0 +1,15 @@
+diff --git a/crates/polars-compute/src/lib.rs b/crates/polars-compute/src/lib.rs
+index ebe1ef753..6e1eee897 100644
+--- a/crates/polars-compute/src/lib.rs
++++ b/crates/polars-compute/src/lib.rs
+@@ -5,6 +5,10 @@
+     all(feature = "simd", target_arch = "x86_64"),
+     feature(stdarch_x86_avx512)
+ )]
++#![cfg_attr(
++    all(feature = "simd", target_arch = "x86_64"),
++    feature(avx512_target_feature)
++)]
+ 
+ use arrow::types::NativeType;
+ 
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index d5f576e9306f..6b2bf5d213ba 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -59,6 +59,10 @@ buildPythonPackage rec {
     hash = "sha256-OZ7guV/uxa3jGesAh+ubrFjQSNVp5ImfXfPAQxagTj0=";
   };
 
+  patches = [
+    ./avx512.patch
+  ];
+
   # Do not type-check assertions because some of them use unstable features (`is_none_or`)
   postPatch = ''
     while IFS= read -r -d "" path ; do
