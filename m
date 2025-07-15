From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Tue, 15 Jul 2025 15:51:59 +0000
Message-ID: <422670.r3021069843@nixpkgs.nixlore.dev>
In-Reply-To: <422670@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#pullrequestreview-3021069843
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

TL;DR:

```diff
diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
index 726cc105a434..5c650fa181d2 100644
--- a/pkgs/by-name/gi/gibo/package.nix
+++ b/pkgs/by-name/gi/gibo/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
   nix-update-script,
   installShellFiles,
 }:
@@ -36,12 +38,13 @@ buildGoModule (finalAttrs: {
   '';
 
   doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/gibo version | grep -F "${finalAttrs.version}"
-    runHook postInstallCheck
-  '';
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   passthru.updateScript = nix-update-script { };
 ```

### Motivation:

The reason for `gibo verison` failing is that Go's `init` routines run at program startup time, which are executed every time, which includes simply trying to look for the version.

One of the routines invoked by a `init` function determines [where gibo stores its boilerplates](https://github.com/simonwhitaker/gibo/blob/7f070e68b3bdad989f75f9d819cf7af2c1eca5d4/cmd/root.go#L18).
In turn, this calls [os.UserCacheDir](https://github.com/simonwhitaker/gibo/blob/7f070e68b3bdad989f75f9d819cf7af2c1eca5d4/utils/utils.go#L18), which looks for `$XDG_CACHE_HOME` and `$HOME` [on Unix and Darwin systems](https://pkg.go.dev/os#UserCacheDir), which do not exist when `versionCheckHook` is running its checks, as it clears its environment by default.

### Solution

Until recently, it was impossible to pass environment variables until https://github.com/NixOS/nixpkgs/commit/23bd27a21c22a84f026cea314d3581344d2f17eb, which implements this via `versionCheckKeepEnvironment`.
To achieve a clean `$HOME` value, we can use `writableTmpDirAsHomeHook`, and simply pass `$HOME` to `versionCheckHook` with `versionCheckKeepEnvironment`.
And voilà, we have our solution, which, I can confirm, builds for both `aarch64-linux` and `aarch64-darwin`.
