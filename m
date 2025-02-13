From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add famfo; carapace-bridge: init at 1.2.3
Date: Thu, 13 Feb 2025 15:09:27 +0000
Message-ID: <380979.c2656902775@nixpkgs.nixlore.dev>
In-Reply-To: <380979@nixpkgs.nixlore.dev>
References: <380979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380979#issuecomment-2656902775
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:
```diff
diff --git a/pkgs/by-name/ca/carapace-bridge/package.nix b/pkgs/by-name/ca/carapace-bridge/package.nix
index edf8d29fc24b..cb9b40ae912b 100644
--- a/pkgs/by-name/ca/carapace-bridge/package.nix
+++ b/pkgs/by-name/ca/carapace-bridge/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -20,9 +22,21 @@ buildGoModule rec {
   proxyVendor = true;
   vendorHash = "sha256-R2sk5yqhF+5pVWxCnEx+EKTvNPzg32/JguLMu6R3ETM=";
 
+  patchPhase = ''
+    substituteInPlace cmd/carapace-bridge/main.go \
+      --replace-fail "var version = \"develop\"" "var version = \"$version\""
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {};
+
   meta = {
     description = "Multi-shell completion bridge for carapace";
     homepage = "https://carapace.sh/";
+    changelog = "https://github.com/carapace-sh/carapace-bridge/releases/tag/v${version}";
     maintainers = with lib.maintainers; [ famfo ];
     license = lib.licenses.mit;
     mainProgram = "carapace-bridge";
```
