From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] similarity: init at 0.2.4
Date: Wed, 25 Jun 2025 22:44:03 +0000
Message-ID: <419901.r2959881693@nixpkgs.nixlore.dev>
In-Reply-To: <419901@nixpkgs.nixlore.dev>
References: <419901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419901#pullrequestreview-2959881693
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, seems like and standard rust package.

You may also consider adding the following changes, if you want to:
```patch
diff --git a/pkgs/by-name/si/similarity-ts/package.nix b/pkgs/by-name/si/similarity-ts/package.nix
index bc106f6953ca..0afb100d9df6 100644
--- a/pkgs/by-name/si/similarity-ts/package.nix
+++ b/pkgs/by-name/si/similarity-ts/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
 }:

 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {

   cargoHash = "sha256-mWXH82jx1hb1SMkDSL2rjc+UjtcRGHHKa7evWdmHcxA=";

+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "TypeScript/JavaScript code similarity detection tool";
     homepage = "https://github.com/mizchi/similarity-ts";
```

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
