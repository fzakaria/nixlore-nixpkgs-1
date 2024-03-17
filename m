From: "aprilthepink" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] manually execute postinstall script for vue thingy
Date: Sun, 17 Mar 2024 16:38:43 +0000
Message-ID: <296697.patch.b6b14541c0ab@nixpkgs.nixlore.dev>
In-Reply-To: <296697@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697/commits/b6b14541c0abd9d772d9e7bfd008bd9773e10a27
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharkey/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
index 2c0e6998dc90..57534b249b8a 100644
--- a/pkgs/by-name/sh/sharkey/package.nix
+++ b/pkgs/by-name/sh/sharkey/package.nix
@@ -102,6 +102,11 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm config set store-dir "$STORE_PATH"
     pnpm install --offline --frozen-lockfile --ignore-script
     patchShebangs node_modules/{*,.*}
+
+    (
+      cd node_modules/.pnpm/node_modules/v-code-diff
+      node scripts/postinstall.js
+    )
   '';
 
   postBuild = ''
