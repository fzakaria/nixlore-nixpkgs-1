From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-rs: do not use native cpu optimizations
Date: Tue, 25 Mar 2025 18:55:29 +0000
Message-ID: <393166.patch.790706999e71@nixpkgs.nixlore.dev>
In-Reply-To: <393166@nixpkgs.nixlore.dev>
References: <393166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393166/commits/790706999e717000d4df4586e8de2b94d1f88f74
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-rs/no-native-cpu.patch | 16 ++++++++++++++++
 pkgs/by-name/mi/mistral-rs/package.nix         |  4 ++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/mi/mistral-rs/no-native-cpu.patch

diff --git a/pkgs/by-name/mi/mistral-rs/no-native-cpu.patch b/pkgs/by-name/mi/mistral-rs/no-native-cpu.patch
new file mode 100644
index 000000000000..07fb98d089a6
--- /dev/null
+++ b/pkgs/by-name/mi/mistral-rs/no-native-cpu.patch
@@ -0,0 +1,16 @@
+diff --git a/.cargo/config.toml b/.cargo/config.toml
+index 4abaaa83d..edc4d6710 100644
+--- a/.cargo/config.toml
++++ b/.cargo/config.toml
+@@ -1,12 +1,5 @@
+-[target.x86_64-unknown-linux-gnu]
+-rustflags = ["-C", "target-cpu=native"]
+-
+-[target.aarch64-apple-darwin]
+-[build]
+-rustflags = ["-C", "target-cpu=native"]
+-
+ [target.wasm32-unknown-unknown]
+ rustflags = ["-C", "target-feature=+simd128"]
+ 
+ [target.x86_64-apple-darwin]
diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index d7c5031b397d..cb65ef0c7110 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -79,6 +79,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-mkxgssJUBtM1DYOhFfj8YKlW61/gd0cgPtMze7YZ9L8=";
   };
 
+  patches = [
+    ./no-native-cpu.patch
+  ];
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-YGGtS8gJJQKIgXxMWjO05ikSVdfVNs+cORbJ+Wf88y4=";
 
