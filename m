From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/profiles/hardened: don't enable by default"
Date: Wed, 19 Feb 2025 16:53:29 +0000
Message-ID: <383425.patch.b964d0d6686b@nixpkgs.nixlore.dev>
In-Reply-To: <383425@nixpkgs.nixlore.dev>
References: <383425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383425/commits/b964d0d6686bcc131a942da65daa757c286eb521
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/hardened.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
index f9526b91222c..dc3bf597cd4b 100644
--- a/nixos/modules/profiles/hardened.nix
+++ b/nixos/modules/profiles/hardened.nix
@@ -22,7 +22,10 @@ let
     ;
 in
 {
-  options.profiles.hardened = mkEnableOption "hardened";
+  options.profiles.hardened = mkEnableOption "hardened" // {
+    default = true;
+    example = false;
+  };
   config = mkIf config.profiles.hardened {
     meta = {
       maintainers = [
