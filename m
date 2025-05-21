From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitoxide: 0.42.0 -> 0.44.0
Date: Wed, 21 May 2025 15:40:48 +0000
Message-ID: <409462.patch.060c427f4571@nixpkgs.nixlore.dev>
In-Reply-To: <409462@nixpkgs.nixlore.dev>
References: <409462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409462/commits/060c427f457130d7698114006bb39aea1ab9f53c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/gitoxide/fix-cargo-dependencies.patch  | 24 -------------------
 pkgs/by-name/gi/gitoxide/package.nix          | 16 ++++---------
 2 files changed, 5 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch

diff --git a/pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch b/pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch
deleted file mode 100644
index ea9f7f54a7d2..000000000000
--- a/pkgs/by-name/gi/gitoxide/fix-cargo-dependencies.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff -ur a/gix-packetline/Cargo.toml b/gix-packetline/Cargo.toml
---- a/gix-packetline/Cargo.toml
-+++ b/gix-packetline/Cargo.toml
-@@ -24,7 +24,7 @@
- ## If set, all IO will become blocking. The same types will be used preventing side-by-side usage of blocking and non-blocking IO.
- blocking-io = []
- ## Implement IO traits from `futures-io`.
--async-io = ["dep:futures-io", "dep:futures-lite", "dep:pin-project-lite"]
-+async-io = ["dep:futures-io", "futures-lite", "dep:pin-project-lite"]
- 
- #! ### Other
- ## Data structures implement `serde::Serialize` and `serde::Deserialize`.
-diff -ur a/gix-protocol/Cargo.toml b/gix-protocol/Cargo.toml
---- a/gix-protocol/Cargo.toml
-+++ b/gix-protocol/Cargo.toml
-@@ -34,7 +34,7 @@
-     "gix-transport/async-client",
-     "dep:async-trait",
-     "dep:futures-io",
--    "dep:futures-lite",
-+    "futures-lite",
-     "handshake",
-     "fetch"
- ]
diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 3a3c636ba646..08ea7a87f276 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -18,23 +18,17 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "gitoxide";
-  version = "0.42.0";
+  version = "0.44.0";
 
   src = fetchFromGitHub {
     owner = "GitoxideLabs";
     repo = "gitoxide";
-    rev = "v${version}";
-    hash = "sha256-hrCWt4cCnlH3NKH5Uugf/rvVN+YpbeZgZ/lhnQGZ2I0=";
+    tag = "v${version}";
+    hash = "sha256-TZK4H0PRxsjzDhW05bXD7GkP2JHrBb1tu/oid6GkAWs=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-q35MQGN/tvsK7gg0a/ljoVY6wedy7rwKlSakONgBIgk=";
-
-  patches = [
-    # TODO: remove after next update
-    # https://github.com/GitoxideLabs/gitoxide/pull/1929
-    ./fix-cargo-dependencies.patch
-  ];
+  cargoHash = "sha256-5kd9drLnejphmJ6KQ1jSmerIt+rRB4/rFKxhuedkpRk=";
 
   nativeBuildInputs = [
     cmake
@@ -62,7 +56,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Command-line application for interacting with git repositories";
     homepage = "https://github.com/GitoxideLabs/gitoxide";
-    changelog = "https://github.com/GitoxideLabs/gitoxide/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/GitoxideLabs/gitoxide/blob/${src.tag}/CHANGELOG.md";
     license = with licenses; [
       mit # or
       asl20
