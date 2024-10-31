From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ripgrep: switch to apple-sdk_11
Date: Thu, 31 Oct 2024 07:50:04 +0000
Message-ID: <352554.patch.1fd72f2d4299@nixpkgs.nixlore.dev>
In-Reply-To: <352554@nixpkgs.nixlore.dev>
References: <352554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352554/commits/1fd72f2d42999596698b63a231ed73585dac33c9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ripgrep/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix     | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
index e3270f359f1b..c6d3884921be 100644
--- a/pkgs/tools/text/ripgrep/default.nix
+++ b/pkgs/tools/text/ripgrep/default.nix
@@ -4,7 +4,7 @@
 , rustPlatform
 , installShellFiles
 , pkg-config
-, Security
+, apple-sdk_11
 , withPCRE2 ? true
 , pcre2
 }:
@@ -28,7 +28,7 @@ in rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ installShellFiles ]
     ++ lib.optional withPCRE2 pkg-config;
   buildInputs = lib.optional withPCRE2 pcre2
-    ++ lib.optional stdenv.hostPlatform.isDarwin Security;
+    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
 
   buildFeatures = lib.optional withPCRE2 "pcre2";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0f38a1fb2d5..0b984355e02f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8102,9 +8102,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  ripgrep = callPackage ../tools/text/ripgrep {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  ripgrep = callPackage ../tools/text/ripgrep { };
 
   ripgrep-all = callPackage ../tools/text/ripgrep-all {
     inherit (darwin.apple_sdk.frameworks) Security;
