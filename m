From: "ilsubyeega" <git@fmt.kr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] figma-agent: 0.3.2 -> 0.3.2-unstable-2024-11-16
Date: Mon, 07 Jul 2025 08:37:11 +0000
Message-ID: <423149.patch.c76fa2a81530@nixpkgs.nixlore.dev>
In-Reply-To: <423149@nixpkgs.nixlore.dev>
References: <423149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423149/commits/c76fa2a8153034b61d6efc81a66faf62cb7c1f0c
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/figma-agent/0001-update-time.patch     | 59 -------------------
 pkgs/by-name/fi/figma-agent/package.nix       | 22 +++----
 2 files changed, 12 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/fi/figma-agent/0001-update-time.patch

diff --git a/pkgs/by-name/fi/figma-agent/0001-update-time.patch b/pkgs/by-name/fi/figma-agent/0001-update-time.patch
deleted file mode 100644
index b136a02d49eb..000000000000
--- a/pkgs/by-name/fi/figma-agent/0001-update-time.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From aaa07b6430c555a8c41f458ccf0eca2213e82317 Mon Sep 17 00:00:00 2001
-From: wxt <3264117476@qq.com>
-Date: Sat, 28 Sep 2024 11:06:40 +0800
-Subject: [PATCH] update time
-
----
- Cargo.lock | 16 ++++++++++++----
- 1 file changed, 12 insertions(+), 4 deletions(-)
-
-diff --git a/Cargo.lock b/Cargo.lock
-index 282fe41..8b308d5 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -952,6 +952,12 @@ dependencies = [
-  "minimal-lexical",
- ]
- 
-+[[package]]
-+name = "num-conv"
-+version = "0.1.0"
-+source = "registry+https://github.com/rust-lang/crates.io-index"
-+checksum = "51d515d32fb182ee37cda2ccdcb92950d6a3c2893aa280e540671c2cd0f3b1d9"
-+
- [[package]]
- name = "object"
- version = "0.32.2"
-@@ -1313,12 +1319,13 @@ dependencies = [
- 
- [[package]]
- name = "time"
--version = "0.3.31"
-+version = "0.3.36"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f657ba42c3f86e7680e53c8cd3af8abbe56b5491790b46e22e19c0d57463583e"
-+checksum = "5dfd88e563464686c916c7e46e623e520ddc6d79fa6641390f2e3fa86e83e885"
- dependencies = [
-  "deranged",
-  "itoa",
-+ "num-conv",
-  "powerfmt",
-  "serde",
-  "time-core",
-@@ -1333,10 +1340,11 @@ checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
- 
- [[package]]
- name = "time-macros"
--version = "0.2.16"
-+version = "0.2.18"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "26197e33420244aeb70c3e8c78376ca46571bc4e701e4791c2cd9f57dcb3a43f"
-+checksum = "3f252a68540fde3a3877aeea552b832b40ab9a69e318efd078774a01ddee1ccf"
- dependencies = [
-+ "num-conv",
-  "time-core",
- ]
- 
--- 
-2.46.0
-
diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
index a342a7e56348..065558ad4cbb 100644
--- a/pkgs/by-name/fi/figma-agent/package.nix
+++ b/pkgs/by-name/fi/figma-agent/package.nix
@@ -6,23 +6,19 @@
   fontconfig,
   freetype,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "figma-agent";
-  version = "0.3.2";
+  version = "0.3.2-unstable-2024-11-16";
 
   src = fetchFromGitHub {
     owner = "neetly";
     repo = "figma-agent-linux";
-    tag = version;
-    sha256 = "sha256-iXLQOc8gomOik+HIIoviw19II5MD6FM0W5DT3aqtIcM=";
+    rev = "6709a1b7ffcbfb227472d8f017bfbbda77ddca7d";
+    sha256 = "sha256-Cq+ivyrj6wt7DEUM730BG44sMkpOMt4qxb+J3itVar4=";
   };
 
-  cargoPatches = [
-    ./0001-update-time.patch
-  ];
-
   useFetchCargoVendor = true;
-  cargoHash = "sha256-4OAce76XCLlngC7BrX8eiQlHo+Mi2Tfrb9t1Rc/gSFA=";
+  cargoHash = "sha256-QdEs1zaQ2CQT50nIhKxtp7zpJfa64xQgOy3sTOUGmxk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -34,11 +30,17 @@ rustPlatform.buildRustPackage rec {
     freetype
   ];
 
+  checkFlags = [
+    # All tests fail due to unavailable bindings
+    "--skip=figma-agent-freetype-sys"
+  ];
+
   meta = {
+    description = "Figma Agent for Linux with a focus on performance";
     homepage = "https://github.com/neetly/figma-agent-linux";
-    description = "Figma Agent for Linux (a.k.a. Font Helper)";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ercao ];
     mainProgram = "figma-agent";
+    platforms = lib.platforms.linux;
   };
 }
