From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] teleport_17: 17.4.2 -> 17.4.3; teleport_16: 16.5.0 -> 16.5.1; teleport_15: 15.4.30 -> 15.4.31
Date: Thu, 24 Apr 2025 07:57:00 +0000
Message-ID: <401346.patch.4287d4e68a19@nixpkgs.nixlore.dev>
In-Reply-To: <401346@nixpkgs.nixlore.dev>
References: <401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401346/commits/4287d4e68a19a95ceb101800029aa1a8c08b4ba1
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gravitational/teleport/releases/tag/v17.4.3
Diff: https://github.com/gravitational/teleport/compare/v17.4.2...v17.4.3

Changelog: https://github.com/gravitational/teleport/releases/tag/v16.5.1
Diff: https://github.com/gravitational/teleport/compare/v16.5.0...v16.5.1

Changelog: https://github.com/gravitational/teleport/releases/tag/v15.4.31
Diff: https://github.com/gravitational/teleport/compare/v15.4.30...v15.4.31
(cherry picked from commit b825db835b111886197a8ac3ac3bfdc70934efba)
---
 pkgs/servers/teleport/15/default.nix              | 10 +++++-----
 pkgs/servers/teleport/16/default.nix              | 10 +++++-----
 pkgs/servers/teleport/17/default.nix              |  6 +++---
 .../teleport/disable-wasm-opt-for-ironrdp.patch   | 15 +++++++++++++++
 pkgs/servers/teleport/generic.nix                 | 14 +++++++-------
 5 files changed, 35 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/servers/teleport/disable-wasm-opt-for-ironrdp.patch

diff --git a/pkgs/servers/teleport/15/default.nix b/pkgs/servers/teleport/15/default.nix
index d3a0133b6ac2..d20280cebef5 100644
--- a/pkgs/servers/teleport/15/default.nix
+++ b/pkgs/servers/teleport/15/default.nix
@@ -2,11 +2,11 @@
 import ../generic.nix (
   args
   // {
-    version = "15.4.30";
-    hash = "sha256-qLGlhCDfIPVJfKI37Wv2XNl5tdloq48wJu8V/ww0yHc=";
-    vendorHash = "sha256-aM7VYauCC6zytFELKNyUa30H17ErFmBkyEr+eDoF92g=";
-    yarnHash = "sha256-63JX0rAMyZA58CdaqHlTXlL7npvKcYnhVIh1NaJEmBk=";
-    cargoHash = "sha256-2lIhtIWl26xoH7XxhPEmG/2FpfwgTC7kmahCim1W4To=";
+    version = "15.4.31";
+    hash = "sha256-3jbz10ru5SqSGLH9m5rTmPfN9fxSmYJXrbV7B2Bh2Mo=";
+    vendorHash = "sha256-J4N2VbiIzfyZJtFvmwW6xZLxB2F9bDRRDfOaWLoHT/4=";
+    yarnHash = "sha256-3Ady46LXa3TSSwmWY+GDiS1j5qR5VIuJ5Z+iW5g0SAA=";
+    cargoHash = "sha256-aXKrUo+Q9gK09TP9W2PQ3TjDwBtIlUopZL6AJVAiszE=";
 
     wasm-bindgen-cli = wasm-bindgen-cli.override {
       version = "0.2.100";
diff --git a/pkgs/servers/teleport/16/default.nix b/pkgs/servers/teleport/16/default.nix
index ff974bc7ae52..3bcab536a71c 100644
--- a/pkgs/servers/teleport/16/default.nix
+++ b/pkgs/servers/teleport/16/default.nix
@@ -2,11 +2,11 @@
 import ../generic.nix (
   args
   // {
-    version = "16.5.0";
-    hash = "sha256-d634UB/YGDdAeBEJcRsRE5gqd31oQX3P4HJ+PoMQUmk=";
-    vendorHash = "sha256-0/ZYG8mYv3B0YJ89NJVG7M29/hU2zBtSXmoD32VEqpk=";
-    pnpmHash = "sha256-dqCfwMzSnEPQXz1bsroqSihkvw2Kcvyz+A4fpa52LVk=";
-    cargoHash = "sha256-NASNBk4QVoqe2cz4l94aXo6pUtF8Qxwb61XRI/ErjTs=";
+    version = "16.5.1";
+    hash = "sha256-qDXJuKQ1IJ0+v4m5glEKNZVUBuLhG95MOzo0u3Ma2Qw=";
+    vendorHash = "sha256-pHAiJ080lyWtb7xbwSeD9g8JlyXZyqtZC2IpsUJ7YaY=";
+    pnpmHash = "sha256-XHiox+UYhGYgo+inrnOVy0qvPXm7xoCaGfAC4FQmaMM=";
+    cargoHash = "sha256-04zykCcVTptEPGy35MIWG+tROKFzEepLBmn04mSbt7I=";
 
     # wasm-bindgen-cli version must match the version of wasm-bindgen in Cargo.lock
     wasm-bindgen-cli = wasm-bindgen-cli.override {
diff --git a/pkgs/servers/teleport/17/default.nix b/pkgs/servers/teleport/17/default.nix
index 4907b21d80a1..703bd067c819 100644
--- a/pkgs/servers/teleport/17/default.nix
+++ b/pkgs/servers/teleport/17/default.nix
@@ -2,10 +2,10 @@
 import ../generic.nix (
   args
   // {
-    version = "17.4.2";
-    hash = "sha256-hiitFUN7bJR68sh/HrWsQMUm1lM2J3yjSoIT7mv/ldo=";
+    version = "17.4.3";
+    hash = "sha256-MdtvtM5Nd+e7eSmHf4OwdjuQ2rUjwsAusvO7kATnru0=";
     vendorHash = "sha256-03qkUH7UfAF0FwbG5enKf9Ke1teN89vmzk8yRfGvmPg=";
-    pnpmHash = "sha256-Hh4R+mkJJp9CR4NHw+VFzLPxb7e9T1BQkey0in2t934=";
+    pnpmHash = "sha256-zx1OKAeFo5zWvGHDdOOvtmYB+tX9sW5sIrXY2AXjPN0=";
     cargoHash = "sha256-0PT9y56V/WHo3M5TcpVWBuHcQMZ0w2L4rEuXuTvVNFU=";
   }
 )
diff --git a/pkgs/servers/teleport/disable-wasm-opt-for-ironrdp.patch b/pkgs/servers/teleport/disable-wasm-opt-for-ironrdp.patch
new file mode 100644
index 000000000000..05ecdb6f78cb
--- /dev/null
+++ b/pkgs/servers/teleport/disable-wasm-opt-for-ironrdp.patch
@@ -0,0 +1,15 @@
+# Based on https://github.com/gravitational/teleport/commit/994890fb05360b166afd981312345a4cf01bc422.patch?full_index=1
+diff --git a/web/packages/shared/libs/ironrdp/Cargo.toml b/web/packages/shared/libs/ironrdp/Cargo.toml
+index 4252ba95372bdab9a1e2f74e164e303bedd5eee8..4c203290984223564f50ee775a137e86f3c2ddf0 100644
+--- a/web/packages/shared/libs/ironrdp/Cargo.toml
++++ b/web/packages/shared/libs/ironrdp/Cargo.toml
+@@ -7,6 +7,9 @@ publish.workspace = true
+ 
+ # See more keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html
+ 
++[package.metadata.wasm-pack.profile.release]
++wasm-opt = false
++
+ [lib]
+ crate-type = ["cdylib"]
+ 
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 09113353aa3d..137ecee66483 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -121,11 +121,7 @@ let
       );
 
     patches = lib.optional (lib.versionAtLeast version "16") [
-      (fetchpatch {
-        name = "disable-wasm-opt-for-ironrdp.patch";
-        url = "https://github.com/gravitational/teleport/commit/994890fb05360b166afd981312345a4cf01bc422.patch?full_index=1";
-        hash = "sha256-Y5SVIUQsfi5qI28x5ccoRkBjpdpeYn0mQk8sLO644xo=";
-      })
+      ./disable-wasm-opt-for-ironrdp.patch
     ];
 
     configurePhase = ''
@@ -152,11 +148,15 @@ let
       ${
         if lib.versionAtLeast version "15" then
           ''
-            pushd web/packages/teleport
+            pushd web/packages
+            pushd shared
             # https://github.com/gravitational/teleport/blob/6b91fe5bbb9e87db4c63d19f94ed4f7d0f9eba43/web/packages/teleport/README.md?plain=1#L18-L20
-            RUST_MIN_STACK=16777216 wasm-pack build ./src/ironrdp --target web --mode no-install
+            RUST_MIN_STACK=16777216 wasm-pack build ./libs/ironrdp --target web --mode no-install
+            popd
+            pushd teleport
             vite build
             popd
+            popd
           ''
         else
           "yarn build-ui-oss"
