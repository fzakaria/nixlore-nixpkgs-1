From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-quickfix: fix darwin build
Date: Sat, 29 Mar 2025 17:55:21 +0000
Message-ID: <394388.patch.6ba0f0a820c6@nixpkgs.nixlore.dev>
In-Reply-To: <394388@nixpkgs.nixlore.dev>
References: <394388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394388/commits/6ba0f0a820c614d80db5e5e474ca4e2ea883d472
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-quickfix/default.nix             | 6 ++----
 pkgs/top-level/all-packages.nix                             | 4 +---
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/version-management/git-quickfix/default.nix b/pkgs/applications/version-management/git-quickfix/default.nix
index 332e2eb983b4..3649ffb7d400 100644
--- a/pkgs/applications/version-management/git-quickfix/default.nix
+++ b/pkgs/applications/version-management/git-quickfix/default.nix
@@ -6,8 +6,7 @@
   pkg-config,
   rustPlatform,
   stdenv,
-  Security,
-  SystemConfiguration,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,9 +26,8 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Security
-      SystemConfiguration
       libiconv
+      zlib
     ];
 
   useFetchCargoVendor = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a5dc5d9c62c..dd4bc00a41de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1191,9 +1191,7 @@ with pkgs;
 
   git-publish = python3Packages.callPackage ../applications/version-management/git-publish { };
 
-  git-quickfix = callPackage ../applications/version-management/git-quickfix {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
-  };
+  git-quickfix = callPackage ../applications/version-management/git-quickfix { };
 
   git-recent = callPackage ../applications/version-management/git-recent {
     util-linux = if stdenv.hostPlatform.isLinux then util-linuxMinimal else util-linux;
