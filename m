From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cargo-deb: fix build
Date: Thu, 31 Oct 2024 13:05:53 +0000
Message-ID: <352600.patch.2fc55960016b@nixpkgs.nixlore.dev>
In-Reply-To: <352600@nixpkgs.nixlore.dev>
References: <352600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352600/commits/2fc55960016bbaee80bbdbeaaf314976ad304885
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-workspace.resolver-1-for-cargo-1.82.patch | 24 +++++++++++++++++++
 pkgs/by-name/ca/cargo-deb/package.nix         |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-deb/0001-fix-build-set-workspace.resolver-1-for-cargo-1.82.patch

diff --git a/pkgs/by-name/ca/cargo-deb/0001-fix-build-set-workspace.resolver-1-for-cargo-1.82.patch b/pkgs/by-name/ca/cargo-deb/0001-fix-build-set-workspace.resolver-1-for-cargo-1.82.patch
new file mode 100644
index 000000000000..70ea31df6195
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-deb/0001-fix-build-set-workspace.resolver-1-for-cargo-1.82.patch
@@ -0,0 +1,24 @@
+From 20d5a681eb0f731c1c18c0a91158f7afb30f19e0 Mon Sep 17 00:00:00 2001
+From: wxt <3264117476@qq.com>
+Date: Thu, 31 Oct 2024 20:58:25 +0800
+Subject: [PATCH] fix(build): set workspace.resolver = 1 for cargo 1.82
+
+---
+ Cargo.toml | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/Cargo.toml b/Cargo.toml
+index 9d4ceb5..d6daa7f 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -89,6 +89,7 @@ rstest = { version = "0.22", default-features = false }
+ lazy_static = "1.5.0"
+ 
+ [workspace]
++resolver = "1"
+ exclude = ["example", "tests/*", "test-resources"]
+ 
+ [package.metadata.docs.rs]
+-- 
+2.46.1
+
diff --git a/pkgs/by-name/ca/cargo-deb/package.nix b/pkgs/by-name/ca/cargo-deb/package.nix
index 7f60cff5e1c2..0a0e5d85d881 100644
--- a/pkgs/by-name/ca/cargo-deb/package.nix
+++ b/pkgs/by-name/ca/cargo-deb/package.nix
@@ -17,6 +17,10 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-ReXDrbFY2qY/0TUYD+EiP9Qa9KwMGb9iLL+tdfDLSpc=";
   };
 
+  patches = [
+    ./0001-fix-build-set-workspace.resolver-1-for-cargo-1.82.patch
+  ];
+
   cargoHash = "sha256-yBMeiYWsb+D8WzWRDDi9JFZTFvQAQ7QUeGDb6yFelD8=";
 
   nativeBuildInputs = [
