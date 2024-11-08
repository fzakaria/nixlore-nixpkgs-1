From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] cargo-crev: use new darwin SDK pattern
Date: Fri, 08 Nov 2024 05:11:23 +0000
Message-ID: <354399.patch.34203a9ba102@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/34203a9ba10275a8e2dc7bf7457176ebe72b5eb2
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-crev/default.nix | 8 ++------
 pkgs/top-level/all-packages.nix                    | 4 +---
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-crev/default.nix b/pkgs/development/tools/rust/cargo-crev/default.nix
index da46ef164fa6..90bf6ed5288a 100644
--- a/pkgs/development/tools/rust/cargo-crev/default.nix
+++ b/pkgs/development/tools/rust/cargo-crev/default.nix
@@ -1,13 +1,9 @@
-{ lib, stdenv
+{ lib
 , fetchFromGitHub
 , rustPlatform
 , perl
 , pkg-config
-, SystemConfiguration
-, Security
-, CoreFoundation
 , curl
-, libiconv
 , openssl
 , git
 }:
@@ -33,7 +29,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ perl pkg-config ];
 
-  buildInputs = [ curl openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ SystemConfiguration Security CoreFoundation libiconv ];
+  buildInputs = [ curl openssl ];
 
   nativeCheckInputs = [ git ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b779b859e92..dde5ef7bab0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7099,9 +7099,7 @@ with pkgs;
   cargo-cache = callPackage ../development/tools/rust/cargo-cache {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  cargo-crev = callPackage ../development/tools/rust/cargo-crev {
-    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration CoreFoundation;
-  };
+  cargo-crev = callPackage ../development/tools/rust/cargo-crev { };
   cargo-fund = callPackage ../development/tools/rust/cargo-fund {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
