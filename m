From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vector: use new darwin SDK pattern
Date: Mon, 13 Jan 2025 09:08:22 +0000
Message-ID: <373392.patch.e41c77e4c82a@nixpkgs.nixlore.dev>
In-Reply-To: <373392@nixpkgs.nixlore.dev>
References: <373392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373392/commits/e41c77e4c82aeee27ac37064854dad6b12b8e3ba
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 6 ------
 pkgs/top-level/all-packages.nix    | 4 +---
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index d829653cc99f..89da20033788 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -11,11 +11,8 @@
   zstd,
   rust-jemalloc-sys,
   rust-jemalloc-sys-unprefixed,
-  Security,
   libiconv,
   coreutils,
-  CoreServices,
-  SystemConfiguration,
   tzdata,
   cmake,
   perl,
@@ -63,11 +60,8 @@ rustPlatform.buildRustPackage {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ rust-jemalloc-sys-unprefixed ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       rust-jemalloc-sys
-      Security
       libiconv
       coreutils
-      CoreServices
-      SystemConfiguration
     ];
 
   # Rust 1.80.0 introduced the unexepcted_cfgs lint, which requires crates to allowlist custom cfg options that they inspect.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f8b34298890..3ed3b6aa1cd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17655,9 +17655,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  vector = callPackage ../tools/misc/vector {
-    inherit (darwin.apple_sdk.frameworks) Security CoreServices SystemConfiguration;
-  };
+  vector = callPackage ../tools/misc/vector { };
 
   hjson = with python3Packages; toPythonApplication hjson;
 
