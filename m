From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cliscord: modernize
Date: Fri, 18 Apr 2025 04:15:33 +0000
Message-ID: <399643.patch.a8c3a293c743@nixpkgs.nixlore.dev>
In-Reply-To: <399643@nixpkgs.nixlore.dev>
References: <399643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399643/commits/a8c3a293c7430eb9991e93174ec2213ec8342961
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cliscord/default.nix  | 19 ++++++++-----------
 pkgs/top-level/all-packages.nix |  4 +---
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/misc/cliscord/default.nix b/pkgs/misc/cliscord/default.nix
index 5531b8c9805e..41f2f38e74ee 100644
--- a/pkgs/misc/cliscord/default.nix
+++ b/pkgs/misc/cliscord/default.nix
@@ -1,36 +1,33 @@
 {
   lib,
-  stdenv,
   rustPlatform,
+  fetchFromGitHub,
   openssl,
   pkg-config,
-  fetchFromGitHub,
-  Security,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "cliscord";
-  version = "unstable-2022-10-07";
+  version = "0-unstable-2022-10-07";
 
   src = fetchFromGitHub {
     owner = "somebody1234";
-    repo = pname;
+    repo = "cliscord";
     rev = "d62317d55c07ece8c9d042dcd74b62e58c9bfaeb";
     hash = "sha256-dmR49yyErahOUxR9pGW1oYy8Wq5SWOprK317u+JPBv4=";
   };
 
-  buildInputs = [ openssl ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
+  buildInputs = [ openssl ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-bJA+vqbhXeygIAg9HWom3xSuPpJgJY5FLb8UMBjrh7U=";
 
-  meta = with lib; {
+  meta = {
     description = "Simple command-line tool to send text and files to discord";
     homepage = "https://github.com/somebody1234/cliscord";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lom ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lom ];
     mainProgram = "cliscord";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff9041c61f98..385cd3a03903 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7292,9 +7292,7 @@ with pkgs;
     jdk = graalvmPackages.graalvm-ce;
   };
 
-  cliscord = callPackage ../misc/cliscord {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
+  cliscord = callPackage ../misc/cliscord { };
 
   clojupyter = callPackage ../applications/editors/jupyter-kernels/clojupyter {
     jre = jre8;
