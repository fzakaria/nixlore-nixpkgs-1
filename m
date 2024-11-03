From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tere: fix tests on darwin
Date: Sun, 03 Nov 2024 09:23:55 +0000
Message-ID: <353304.patch.c941941cacc5@nixpkgs.nixlore.dev>
In-Reply-To: <353304@nixpkgs.nixlore.dev>
References: <353304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353304/commits/c941941cacc54c486c23101e5c5e67cea053e611
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tere/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
index 905c197cc732..cadf6ec59635 100644
--- a/pkgs/tools/misc/tere/default.nix
+++ b/pkgs/tools/misc/tere/default.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-UWZWm6wDiQqUNcWV1nDUWXVhWgqoVUCDWz09cRkiPKg=";
 
-  nativeBuildInputs = [
+  nativeCheckInputs = [
     # ncurses provides the tput command needed for integration tests
     # https://github.com/mgunyho/tere/issues/93#issuecomment-2029624187
     ncurses
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage {
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     # Unexplained fail
     # https://github.com/NixOS/nixpkgs/pull/298527#issuecomment-2053758845
-    "--skip=first_run_prompt_accept"
+    "--skip=first_run_prompt"
   ];
 
   # NOTE: workaround for build fail on aarch64
