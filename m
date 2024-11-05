From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemurs: fix build error caused by https://github.com/rust-lang/rust/issues/115010
Date: Tue, 05 Nov 2024 12:56:39 +0000
Message-ID: <353820.patch.cb11b48c1bab@nixpkgs.nixlore.dev>
In-Reply-To: <353820@nixpkgs.nixlore.dev>
References: <353820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353820/commits/cb11b48c1bab856a7b73a9074b13cd7567c8d982
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-static-lifetime-string.patch     | 22 +++++++++++++++++++
 .../display-managers/lemurs/default.nix       | 12 ++++++++--
 2 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/display-managers/lemurs/0001-fix-static-lifetime-string.patch

diff --git a/pkgs/applications/display-managers/lemurs/0001-fix-static-lifetime-string.patch b/pkgs/applications/display-managers/lemurs/0001-fix-static-lifetime-string.patch
new file mode 100644
index 000000000000..fd2e06e2080f
--- /dev/null
+++ b/pkgs/applications/display-managers/lemurs/0001-fix-static-lifetime-string.patch
@@ -0,0 +1,22 @@
+tree 18207ad257a4c0a9ffc4fd250360a91d0b5240cb
+parent 37963b8ff6945ae8bdbabee658e5e36d0f67b84a
+author Noa Aarts <noa@voorwaarts.nl> Tue Nov 5 13:49:49 2024 +0100
+committer Noa Aarts <noa@voorwaarts.nl> Tue Nov 5 13:49:49 2024 +0100
+
+fix static lifetime for string
+
+This fixes a compiler error without changing functionality
+
+diff --git a/src/config.rs b/src/config.rs
+index f4bca31..a4fc6bf 100644
+--- a/src/config.rs
++++ b/src/config.rs
+@@ -645,7 +645,7 @@ struct Variable<'a> {
+ }
+ 
+ impl<'a> Variable<'a> {
+-    const START_SYMBOL: &str = "$";
++    const START_SYMBOL: &'static str = "$";
+ 
+     fn span(&self) -> std::ops::Range<usize> {
+         self.start..self.start + Self::START_SYMBOL.len() + self.ident.len()
diff --git a/pkgs/applications/display-managers/lemurs/default.nix b/pkgs/applications/display-managers/lemurs/default.nix
index bb085c8a406b..e2526f322509 100644
--- a/pkgs/applications/display-managers/lemurs/default.nix
+++ b/pkgs/applications/display-managers/lemurs/default.nix
@@ -17,6 +17,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-YDopY+wdWlVL2X+/wc1tLSSqFclAkt++JXMK3VodD4s=";
   };
 
+  patches = [
+    # part of https://github.com/coastalwhite/lemurs/commit/09003a830400250ec7745939399fc942c505e6c6, but including the rest of the commit may be breaking
+    ./0001-fix-static-lifetime-string.patch
+  ];
+
   cargoHash = "sha256-uuHPJe+1VsnLRGbHtgTMrib6Tk359cwTDVfvtHnDToo=";
 
   buildInputs = [
@@ -30,8 +35,11 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Customizable TUI display/login manager written in Rust";
     homepage = "https://github.com/coastalwhite/lemurs";
-    license = with licenses; [asl20 mit];
-    maintainers = with maintainers; [jeremiahs];
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with maintainers; [ jeremiahs ];
     mainProgram = "lemurs";
   };
 }
