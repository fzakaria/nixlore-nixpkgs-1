From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-init: fix build, vendor libgit2 for now
Date: Fri, 16 Aug 2024 02:53:00 +0000
Message-ID: <335008.patch.f299eec5a0ea@nixpkgs.nixlore.dev>
In-Reply-To: <335008@nixpkgs.nixlore.dev>
References: <335008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335008/commits/f299eec5a0ea52cd4e5ad2a6cbbb9ba233568a02
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nix-init/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nix-init/default.nix b/pkgs/tools/nix/nix-init/default.nix
index 28d261fd061d..4b63d0e0e0fc 100644
--- a/pkgs/tools/nix/nix-init/default.nix
+++ b/pkgs/tools/nix/nix-init/default.nix
@@ -80,7 +80,10 @@ rustPlatform.buildRustPackage rec {
 
   env = {
     GEN_ARTIFACTS = "artifacts";
-    LIBGIT2_NO_VENDOR = 1;
+    # vendor libgit2 for now, due to incompatible versions
+    # flip back to nixpkgs libgit2 after the deps bump is released
+    # see: https://github.com/nix-community/nix-init/pull/469
+    #LIBGIT2_NO_VENDOR = 1;
     NIX = lib.getExe nix;
     NURL = lib.getExe nurl;
     ZSTD_SYS_USE_PKG_CONFIG = true;
