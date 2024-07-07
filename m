From: "SIGSTACKFAULT" <sigstackfault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zola: 0.18 -> 0.19.1
Date: Sun, 07 Jul 2024 22:53:12 +0000
Message-ID: <325370.patch.fcee118f2ee1@nixpkgs.nixlore.dev>
In-Reply-To: <325370@nixpkgs.nixlore.dev>
References: <325370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325370/commits/fcee118f2ee1d2578f48375cba69275f252be8a0
X-GitHub-Login: SIGSTACKFAULT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipping 0.19.0 because it had a bug in `zola watch`.
---
 pkgs/by-name/zo/zola/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
index 2b25b1fd346b..bc8d79ca9bfd 100644
--- a/pkgs/by-name/zo/zola/package.nix
+++ b/pkgs/by-name/zo/zola/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "zola";
-  version = "0.18.0";
+  version = "0.19.1";
 
   src = fetchFromGitHub {
     owner = "getzola";
     repo = "zola";
     rev = "v${version}";
-    hash = "sha256-kNlFmCqWEfU2ktAMxXNKe6dmAV25voHjHYaovBYsOu8=";
+    hash = "sha256-qvePWGTosOTWsuwcFeOVZ7MePFpMPkC3eosIgjlPRyY=";
   };
 
-  cargoHash = "sha256-JWYuolHh/qdWF+i6WTgz/uDrkQ6V+SDFhEzGGkUA0E4=";
+  cargoHash = "sha256-Q2Zx00Gf89TJcsOFqkq0b4e96clv/CLQE51gGONZZl0=";
 
   nativeBuildInputs = [
     pkg-config
@@ -31,7 +31,8 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     oniguruma
   ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    CoreServices SystemConfiguration
+    CoreServices
+    SystemConfiguration
   ]);
 
   RUSTONIG_SYSTEM_LIBONIG = true;
