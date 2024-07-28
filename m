From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pkgs/top-level/stage.nix: guard pkgsLLVM on Darwin
Date: Sun, 28 Jul 2024 03:36:12 +0000
Message-ID: <330567.patch.8a0da100a1c1@nixpkgs.nixlore.dev>
In-Reply-To: <330567@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567/commits/8a0da100a1c1363fda7d68a5a84c311bae4fe416
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 1cedd8dd1845..a1af0fc3b2b1 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -192,7 +192,7 @@ let
                               nixpkgsFun { inherit crossSystem; })
                               lib.systems.examples;
 
-    pkgsLLVM = nixpkgsFun {
+    pkgsLLVM = if stdenv.hostPlatform.isDarwin then self else nixpkgsFun {
       overlays = [
         (self': super': {
           pkgsLLVM = super';
