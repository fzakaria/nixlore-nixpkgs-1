From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles/hardened: don't enable by default
Date: Wed, 19 Feb 2025 16:28:59 +0000
Message-ID: <383422.patch.c47719a799e0@nixpkgs.nixlore.dev>
In-Reply-To: <383422@nixpkgs.nixlore.dev>
References: <383422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383422/commits/c47719a799e06bfbaf2158e634a52f033b406657
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index dc3bf597cd4b..f9526b91222c 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -22,10 +22,7 @@ let
     ;
 in
 {
-  options.profiles.hardened = mkEnableOption "hardened" // {
-    default = true;
-    example = false;
-  };
+  options.profiles.hardened = mkEnableOption "hardened";
   config = mkIf config.profiles.hardened {
     meta = {
       maintainers = [
