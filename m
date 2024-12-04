From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/aesmd: fix incorrect `mkRemovedOptionModule` option path
Date: Wed, 04 Dec 2024 17:01:33 +0000
Message-ID: <361812.patch.797444df0ffc@nixpkgs.nixlore.dev>
In-Reply-To: <361812@nixpkgs.nixlore.dev>
References: <361812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361812/commits/797444df0ffc6292dd56ae6a88abec97043377e8
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/aesmd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index 1fb440a965e4..4da5c00752d5 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -21,7 +21,7 @@ let
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "debug" ] ''
+    (mkRemovedOptionModule [ "services" "aesmd" "debug" ] ''
       Enable debug mode by overriding the aesmd package directly:
 
           services.aesmd.package = pkgs.sgx-psw.override { debug = true; };
