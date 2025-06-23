From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcosmicAppHook: Fix cross-compilation
Date: Mon, 23 Jun 2025 15:27:01 +0000
Message-ID: <419298.patch.f31b7313b87e@nixpkgs.nixlore.dev>
In-Reply-To: <419298@nixpkgs.nixlore.dev>
References: <419298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419298/commits/f31b7313b87edfc41052635334525d1a65411460
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/li/libcosmicAppHook/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index 549c628c870d..f4bc7bd4f34f 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -46,7 +46,7 @@ makeSetupHook {
   substitutions = {
     fallbackXdgDirs = "${lib.optionalString includeSettings "${targetPackages.cosmic-settings}/share:"}${targetPackages.cosmic-icons}/share";
 
-    cargoLinkerVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
+    cargoLinkerVar = targetPackages.stdenv.hostPlatform.rust.cargoEnvVarTarget;
     # force linking for all libraries that may be dlopen'd by libcosmic/iced apps
     cargoLinkLibs = lib.escapeShellArgs (
       [
