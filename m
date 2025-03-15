From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrr: 0.10.0 -> 0.10.1
Date: Sat, 15 Mar 2025 04:09:22 +0000
Message-ID: <390008.patch.dbb97d9f1c74@nixpkgs.nixlore.dev>
In-Reply-To: <390008@nixpkgs.nixlore.dev>
References: <390008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390008/commits/dbb97d9f1c74c80d4f2877154a9799a2e1ef1eb0
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrr/package.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/nr/nrr/package.nix b/pkgs/by-name/nr/nrr/package.nix
index 58125dbc239b..470c13820a7b 100644
--- a/pkgs/by-name/nr/nrr/package.nix
+++ b/pkgs/by-name/nr/nrr/package.nix
@@ -1,37 +1,23 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
   rustPlatform,
-  darwin,
-  pkg-config,
-  libiconv,
+  fetchFromGitHub,
   enableLTO ? true,
   nrxAlias ? true,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "nrr";
-  version = "0.10.0";
-  __structuredAttrs = true;
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "ryanccn";
     repo = "nrr";
     rev = "v${version}";
-    hash = "sha256-aS3X7Mbb1nXPTk4LCrXM5Vg/vo4IakR7QbVGTKb3ziE=";
+    hash = "sha256-9QoYkYuN9kbcjgjn+7CuqKOKrVaPu8U2W/4KB+M04hg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-6enwskIbVcUhn5T3Fan4Cs/JsfnMX7diQp+9PSa96SM=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreFoundation
-    darwin.apple_sdk.frameworks.Security
-    darwin.apple_sdk.frameworks.IOKit
-    libiconv
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
+  cargoHash = "sha256-ZAGR7Slpt3uUWO7g4GFr7tn8/fYeAxPYZivKAhLkar4=";
 
   env = lib.optionalAttrs enableLTO {
     CARGO_PROFILE_RELEASE_LTO = "fat";
