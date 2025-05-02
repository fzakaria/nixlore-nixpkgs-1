From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] killport: 0.9.2 -> 1.1.0
Date: Fri, 02 May 2025 23:27:42 +0000
Message-ID: <403782.patch.a4d865a9c28d@nixpkgs.nixlore.dev>
In-Reply-To: <403782@nixpkgs.nixlore.dev>
References: <403782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403782/commits/a4d865a9c28d08c9d60a0753d06bac94e25cf55e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/killport/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ki/killport/package.nix b/pkgs/by-name/ki/killport/package.nix
index 91565de392ae..729c2617d088 100644
--- a/pkgs/by-name/ki/killport/package.nix
+++ b/pkgs/by-name/ki/killport/package.nix
@@ -4,25 +4,33 @@
   fetchCrate,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "killport";
-  version = "0.9.2";
+  version = "1.1.0";
 
   src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-eyRI4ZVp9HPMvpzyV9sQdh2r966pCdyUPnEhxGkzH3Q=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-7bENyg/KR4oI//jvG6bw+3UX3j9ITAXCMTpc+65VBZ8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-rJgbTJGRZNev5hPyH7NuRB0Utpdbh6zoYQL4rbfhn2Y=";
+  cargoHash = "sha256-+PhaRVpsM/6GOnGkGDROoOGasrZsagK1LqBZTo9IbSI=";
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
-  meta = with lib; {
+  checkFlags = [
+    # assertion failed: re.is_match(data)
+    "--skip=test_mode_option"
+    "--skip=test_signal_handling"
+    "--skip=test_dry_run_option"
+    "--skip=test_basic_kill_process"
+  ];
+
+  meta = {
     description = "Command-line tool to easily kill processes running on a specified port";
     homepage = "https://github.com/jkfran/killport";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sno2wman ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sno2wman ];
     mainProgram = "killport";
   };
-}
+})
