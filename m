From: "Tygo van den Hurk" <91738110+Tygo-van-den-Hurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ergogen: init at 4.1.0
Date: Thu, 27 Mar 2025 13:33:13 +0000
Message-ID: <393730.patch.4f5e15251434@nixpkgs.nixlore.dev>
In-Reply-To: <393730@nixpkgs.nixlore.dev>
References: <393730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393730/commits/4f5e1525143431b9bea94ca27026d95eb92d06c1
X-GitHub-Login: Tygo-van-den-Hurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/ergogen/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/ergogen/package.nix b/pkgs/by-name/er/ergogen/package.nix
index aa1477b2e02b..8e7834f4344b 100644
--- a/pkgs/by-name/er/ergogen/package.nix
+++ b/pkgs/by-name/er/ergogen/package.nix
@@ -20,12 +20,15 @@ buildNpmPackage (finalAttrs: {
   };
 
   npmDepsHash = "sha256-BQbf/2lWLYnrSjwWjDo6QceFyR+J/vhDcVgCaytGfl0=";
+
   makeCacheWritable = true;
   dontNpmBuild = true;
   npmPackFlags = [ "--ignore-scripts" ];
   NODE_OPTIONS = "--openssl-legacy-provider";
+
   doInstallCheck = true;
-  nativeInstallCheck = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
