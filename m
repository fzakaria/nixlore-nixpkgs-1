From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahoy: 2.2.0 -> 2.4.0
Date: Mon, 14 Apr 2025 20:36:07 +0000
Message-ID: <398663.patch.30ac05c8b282@nixpkgs.nixlore.dev>
In-Reply-To: <398663@nixpkgs.nixlore.dev>
References: <398663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398663/commits/30ac05c8b282fe03eb34befdf1c121594e572b91
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index a1bd10628946..3ce01640ca15 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -2,33 +2,42 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  versionCheckHook,
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ahoy";
-  version = "2.2.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "ahoy-cli";
     repo = "ahoy";
-    tag = "v${version}";
-    hash = "sha256-xwjfY9HudxVz3xEEyRPtWysbojtan56ABBL3KgG0J/8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wYsPutdO9ZkXQu4mrFV56mrJTeSFF/3oRaHO0ia7DHk=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/v2";
+
   # vendor folder exists
   vendorHash = null;
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  ldflags = [ "-X main.version=${finalAttrs.version}" ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Create self-documenting cli programs from YAML files";
     homepage = "https://github.com/ahoy-cli/ahoy";
-    changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/v${version}";
+    changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "ahoy";
   };
-}
+})
