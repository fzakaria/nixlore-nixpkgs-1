From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: fix darwin build
Date: Thu, 14 Dec 2023 12:41:17 +0000
Message-ID: <274216.patch.76df4e2c0c1b@nixpkgs.nixlore.dev>
In-Reply-To: <274216@nixpkgs.nixlore.dev>
References: <274216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274216/commits/76df4e2c0c1b443646d252890f052d907fc50e65
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index ec978b6c301e..4f874b6ffcec 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -420,6 +420,15 @@ final: prev: {
 
   wrangler = prev.wrangler.override (oldAttrs:
     let
+      workerd = {
+        name = "workerd";
+        packageName = "workerd";
+        version = "1.20231030.0";
+        src = fetchurl {
+          url = "https://registry.npmjs.org/workerd/-/workerd-1.20231030.0.tgz";
+          sha512 = "36r129nzz4caz8i44blbbd2isfgypn6jdbprggif8vzy1pbj7zndrn2mq19hkrppxnfpp0zrg8rj3zls7zib9vniimw8zzmvpwrcm7q";
+        };
+      };
       linuxWorkerd = {
         name = "_at_cloudflare_slash_workerd-linux-64";
         packageName = "@cloudflare/workerd-linux-64";
@@ -469,7 +478,8 @@ final: prev: {
         # patch elf is trying to patch binary for sunos
         rm -r $out/lib/node_modules/wrangler/node_modules/@esbuild/sunos-x64
       '';
-      dependencies = oldAttrs.dependencies
+      dependencies = builtins.filter (d: d.packageName != "workerd") oldAttrs.dependencies
+        ++ [ workerd ]
         ++ lib.optional (stdenv.isLinux && stdenv.isx86_64) linuxWorkerd
         ++ lib.optional (stdenv.isLinux && stdenv.isAarch64) linuxWorkerdArm
         ++ lib.optional (stdenv.isDarwin && stdenv.isx86_64) darwinWorkerd
