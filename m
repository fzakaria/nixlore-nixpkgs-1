From: "Karem Abdul-Samad" <kas2020@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] helix: prefer env over shell export
Date: Mon, 08 Apr 2024 17:34:09 +0000
Message-ID: <302623.patch.525dc0535f4c@nixpkgs.nixlore.dev>
In-Reply-To: <302623@nixpkgs.nixlore.dev>
References: <302623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302623/commits/525dc0535f4c16539adcaa6ecece3ffd9b0760a1
X-GitHub-Login: kas2020-commits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/helix/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
index 731bf395ba1e..382104a3d7f7 100644
--- a/pkgs/applications/editors/helix/default.nix
+++ b/pkgs/applications/editors/helix/default.nix
@@ -16,9 +16,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ git installShellFiles ];
 
-  preBuild = ''
-    export HELIX_DEFAULT_RUNTIME="$out/lib/runtime"
-  '';
+  env.HELIX_DEFAULT_RUNTIME = "${placeholder "out"}/lib/runtime";
 
   postInstall = ''
     # not needed at runtime
