From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svdtools: move to pkgs/by-name
Date: Sat, 10 Aug 2024 19:27:51 +0000
Message-ID: <333760.patch.0ac8e9e2b6dc@nixpkgs.nixlore.dev>
In-Reply-To: <333760@nixpkgs.nixlore.dev>
References: <333760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333760/commits/0ac8e9e2b6dc18c2e9b4363973b00abc8d3562dd
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svdtools/package.nix          | 25 +++++++++++++++++++
 .../development/embedded/svdtools/default.nix | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/sv/svdtools/package.nix
 delete mode 100644 pkgs/development/embedded/svdtools/default.nix

diff --git a/pkgs/by-name/sv/svdtools/package.nix b/pkgs/by-name/sv/svdtools/package.nix
new file mode 100644
index 000000000000..1c5aae230f7d
--- /dev/null
+++ b/pkgs/by-name/sv/svdtools/package.nix
@@ -0,0 +1,25 @@
+{ lib
+, rustPlatform
+, fetchCrate
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "svdtools";
+  version = "0.3.17";
+
+  src = fetchCrate {
+    inherit version pname;
+    hash = "sha256-mXxxsAN/KgQOAgVq6jNVtrb11g3WUbU6e+T1Tgmgciw=";
+  };
+
+  cargoHash = "sha256-2qA9xMJFj+28/ZCnz4KKm7T3EiG6NUY01JQvYmmuIOc=";
+
+  meta = with lib; {
+    description = "Tools to handle vendor-supplied, often buggy SVD files";
+    mainProgram = "svdtools";
+    homepage = "https://github.com/stm32-rs/svdtools";
+    changelog = "https://github.com/stm32-rs/svdtools/blob/v${version}/CHANGELOG-rust.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ newam ];
+  };
+}
diff --git a/pkgs/development/embedded/svdtools/default.nix b/pkgs/development/embedded/svdtools/default.nix
deleted file mode 100644
index 1c5aae230f7d..000000000000
--- a/pkgs/development/embedded/svdtools/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib
-, rustPlatform
-, fetchCrate
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "svdtools";
-  version = "0.3.17";
-
-  src = fetchCrate {
-    inherit version pname;
-    hash = "sha256-mXxxsAN/KgQOAgVq6jNVtrb11g3WUbU6e+T1Tgmgciw=";
-  };
-
-  cargoHash = "sha256-2qA9xMJFj+28/ZCnz4KKm7T3EiG6NUY01JQvYmmuIOc=";
-
-  meta = with lib; {
-    description = "Tools to handle vendor-supplied, often buggy SVD files";
-    mainProgram = "svdtools";
-    homepage = "https://github.com/stm32-rs/svdtools";
-    changelog = "https://github.com/stm32-rs/svdtools/blob/v${version}/CHANGELOG-rust.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ newam ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7ebe9d7b5c1..0420320704d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16371,8 +16371,6 @@ with pkgs;
 
   svd2rust = callPackage ../development/tools/rust/svd2rust { };
 
-  svdtools = callPackage ../development/embedded/svdtools { };
-
   swiftPackages = recurseIntoAttrs (callPackage ../development/compilers/swift { });
   inherit (swiftPackages) swift swiftpm sourcekit-lsp swift-format swiftpm2nix;
 
