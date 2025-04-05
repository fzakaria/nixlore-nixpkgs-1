From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitoxide: fix cargo dependencies
Date: Sat, 05 Apr 2025 08:05:28 +0000
Message-ID: <396234.patch.b417ab151992@nixpkgs.nixlore.dev>
In-Reply-To: <396234@nixpkgs.nixlore.dev>
References: <396234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396234/commits/b417ab15199258a34dae57b1a702a0da39e7f236
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/gitoxide/fix-cargo-dependencies.patch  | 24 +++++++++++++++++++
 pkgs/by-name/gi/gitoxide/package.nix          |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch

diff --git a/pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch b/pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch
new file mode 100644
index 000000000000..ea9f7f54a7d2
--- /dev/null
+++ b/pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch
@@ -0,0 +1,24 @@
+diff -ur a/gix-packetline/Cargo.toml b/gix-packetline/Cargo.toml
+--- a/gix-packetline/Cargo.toml
++++ b/gix-packetline/Cargo.toml
+@@ -24,7 +24,7 @@
+ ## If set, all IO will become blocking. The same types will be used preventing side-by-side usage of blocking and non-blocking IO.
+ blocking-io = []
+ ## Implement IO traits from `futures-io`.
+-async-io = ["dep:futures-io", "dep:futures-lite", "dep:pin-project-lite"]
++async-io = ["dep:futures-io", "futures-lite", "dep:pin-project-lite"]
+ 
+ #! ### Other
+ ## Data structures implement `serde::Serialize` and `serde::Deserialize`.
+diff -ur a/gix-protocol/Cargo.toml b/gix-protocol/Cargo.toml
+--- a/gix-protocol/Cargo.toml
++++ b/gix-protocol/Cargo.toml
+@@ -34,7 +34,7 @@
+     "gix-transport/async-client",
+     "dep:async-trait",
+     "dep:futures-io",
+-    "dep:futures-lite",
++    "futures-lite",
+     "handshake",
+     "fetch"
+ ]
diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 9a86fa275b9b..2f2d6c546f88 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -30,6 +30,10 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-q35MQGN/tvsK7gg0a/ljoVY6wedy7rwKlSakONgBIgk=";
 
+  patches = [
+    ./fix-cargo-dependencies.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
