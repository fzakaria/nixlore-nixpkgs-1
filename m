From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] vector: use new darwin SDK pattern
Date: Fri, 08 Nov 2024 05:11:16 +0000
Message-ID: <354399.patch.91cf7e287590@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/91cf7e287590e0be8a4882a9601158a733caa05d
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 8 --------
 pkgs/top-level/all-packages.nix    | 4 +---
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 155bdf4e94c5..6eebb11a40a1 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -12,11 +12,7 @@
   zstd,
   rust-jemalloc-sys,
   rust-jemalloc-sys-unprefixed,
-  Security,
-  libiconv,
   coreutils,
-  CoreServices,
-  SystemConfiguration,
   tzdata,
   cmake,
   perl,
@@ -76,11 +72,7 @@ rustPlatform.buildRustPackage {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ rust-jemalloc-sys-unprefixed ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       rust-jemalloc-sys
-      Security
-      libiconv
       coreutils
-      CoreServices
-      SystemConfiguration
     ];
 
   # Rust 1.80.0 introduced the unexepcted_cfgs lint, which requires crates to allowlist custom cfg options that they inspect.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94bb51fb245c..7c33fcb26125 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18534,9 +18534,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  vector = callPackage ../tools/misc/vector {
-    inherit (darwin.apple_sdk.frameworks) Security CoreServices SystemConfiguration;
-  };
+  vector = callPackage ../tools/misc/vector { };
 
   hjson = with python3Packages; toPythonApplication hjson;
 
