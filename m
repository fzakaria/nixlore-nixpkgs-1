From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Thu, 20 Mar 2025 17:23:00 +0000
Message-ID: <384323.c2741176749@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2741176749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark

Apply this diff. I'd like to tackle package testing for ruffle in a separate PR as this PR has already gone long enough with several other important changes.

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index c37e15dda3f8..a2d9be7f8709 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -16,7 +16,6 @@
   udev,
   libxkbcommon,
   openh264,
-  versionCheckHook,
   writeShellApplication,
   curl,
   jq,
@@ -112,12 +111,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = [ "--version" ];
-  doInstallCheck = false;
-
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
       name = "ruffle-update";
```

Getting an a suitable `passthru.updateScript`, pruning unneeded dependencies and refactoring build phases and package code should be enough for this PR.
