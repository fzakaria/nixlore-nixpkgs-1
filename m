From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nodejs_18: hack to fix build
Date: Thu, 03 Apr 2025 21:35:59 +0000
Message-ID: <395862.patch.68d28ae1bbe6@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/68d28ae1bbe6bbce4f1513a3753c4297aa03f3c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be dropped soon.
---
 pkgs/development/web/nodejs/nodejs.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index e98021bb7e91..6155ce4d4f9d 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -442,9 +442,18 @@ let
         ];
 
       postInstall =
+        let
+          # nodejs_18 does not have node_js2c, and we don't want to rebuild the other ones
+          # FIXME: fix this cleanly in staging
+          tools =
+            if majorVersion == "18" then
+              "{bytecode_builtins_list_generator,mksnapshot,torque,gen-regexp-special-case}"
+            else
+              "{bytecode_builtins_list_generator,mksnapshot,torque,node_js2c,gen-regexp-special-case}";
+        in
         lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
           mkdir -p $dev/bin
-          cp out/Release/{bytecode_builtins_list_generator,mksnapshot,torque,node_js2c,gen-regexp-special-case} $dev/bin
+          cp out/Release/${tools} $dev/bin
         ''
         + ''
 
