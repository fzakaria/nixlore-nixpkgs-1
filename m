From: "x71c9" <108585118+x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/at/atar/package.nix
Date: Sun, 29 Jun 2025 10:32:22 +0000
Message-ID: <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
In-Reply-To: <420955@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955/commits/f1f5aea774993063992a52f84be4dc7c725fa512
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/at/atar/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
index 5900987239b5..7d5f005a938c 100644
--- a/pkgs/by-name/at/atar/package.nix
+++ b/pkgs/by-name/at/atar/package.nix
@@ -31,13 +31,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "atar";
   };
 
-  passthru = {
-    versionCheckHook = true;
-    updateScript = lib.nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "v([0-9.]+)"
-      ];
-    };
-  };
+  passthru.updateScript = nix-update-script { };
 })
