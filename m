From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resp-app: don't replace already present patches in rdbtools override
Date: Tue, 25 Mar 2025 17:04:51 +0000
Message-ID: <393135.patch.7a52c8da7206@nixpkgs.nixlore.dev>
In-Reply-To: <393135@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135/commits/7a52c8da72063bbaa6d0f82267f415902d68670d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/resp-app/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/resp-app/default.nix b/pkgs/applications/misc/resp-app/default.nix
index 25f80e3e2a83..78c810c3dff6 100644
--- a/pkgs/applications/misc/resp-app/default.nix
+++ b/pkgs/applications/misc/resp-app/default.nix
@@ -21,7 +21,7 @@
 let
   rdbtools-patched = rdbtools.overridePythonAttrs (oldAttrs: {
     # Add required additional flag for resp-app
-    patches = [
+    patches = oldAttrs.patches or [ ] ++ [
       (fetchpatch {
         name = "Add-flag-to-parse-only-key-names.patch";
         url = "https://github.com/uglide/redis-rdb-tools/commit/b74946e6fbca589947ef0186429d5ce45a074b87.patch";
