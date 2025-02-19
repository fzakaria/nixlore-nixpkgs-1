From: "danjujan" <44864658+danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpointHook: prefer system-provided nsenter
Date: Wed, 19 Feb 2025 09:04:27 +0000
Message-ID: <383281.patch.c1f962ef394e@nixpkgs.nixlore.dev>
In-Reply-To: <383281@nixpkgs.nixlore.dev>
References: <383281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383281/commits/c1f962ef394e596acbcf365eb46db1ad4cbaec2c
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breakpointHook/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
index 88725ffd4282..bbdcf9e05651 100644
--- a/pkgs/by-name/br/breakpointHook/package.nix
+++ b/pkgs/by-name/br/breakpointHook/package.nix
@@ -9,7 +9,7 @@
 
 let
   attach = buildPackages.writeShellScriptBin "attach" ''
-    export PATH="${
+    export PATH="''${PATH:+''${PATH}:}${
       lib.makeBinPath [
         buildPackages.bash
         buildPackages.coreutils
