From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sudo-rs: refactor module
Date: Wed, 23 Apr 2025 16:05:56 +0000
Message-ID: <401168.patch.2c88eb3331d2@nixpkgs.nixlore.dev>
In-Reply-To: <401168@nixpkgs.nixlore.dev>
References: <401168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401168/commits/2c88eb3331d2f5d697b44a5b8a3bd5b0d9f8a8c6
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/sudo-rs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
index 14c8929f281a..a157bfebfab7 100644
--- a/nixos/modules/security/sudo-rs.nix
+++ b/nixos/modules/security/sudo-rs.nix
@@ -286,7 +286,7 @@ in
       in
       {
         sudo = {
-          source = "${cfg.package.out}/bin/sudo";
+          source = "${lib.getExe cfg.package}";
           inherit
             owner
             group
