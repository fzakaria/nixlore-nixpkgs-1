From: "niggowai" <noreply@niggo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tabby: Fix use the overridden llama-cpp The default llama-cpp package may not support the accelerations requested in the tabby build.
Date: Tue, 25 Mar 2025 21:08:16 +0000
Message-ID: <393202.patch.ed3c26adeefe@nixpkgs.nixlore.dev>
In-Reply-To: <393202@nixpkgs.nixlore.dev>
References: <393202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393202/commits/ed3c26adeefee5846a3374dba465e2ed0bd401c1
X-GitHub-Login: niggowai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index 987d08c8efaa..439c9e866bf2 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -164,7 +164,7 @@ rustPlatform.buildRustPackage {
   postInstall = ''
     # NOTE: Project contains a subproject for building llama-server
     # But, we already have a derivation for this
-    ln -s ${lib.getExe' llama-cpp "llama-server"} $out/bin/llama-server
+    ln -s ${lib.getExe' llamaccpPackage "llama-server"} $out/bin/llama-server
   '';
 
   env = {
