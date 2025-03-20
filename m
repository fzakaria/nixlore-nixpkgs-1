From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Thu, 20 Mar 2025 22:45:59 +0000
Message-ID: <384323.c2741828249@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2741828249
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark 

> Hi,
> 
> I think is better to wait for fix that later. No need to remove.
> 
> Best Regards

I do have strong opinions about including this in *this current PR*. I don't see the need for this check in the first place. 

As per `doc/build-helpers/testers.chapter.md` regarding `versionCheckHook` 

>  - Catch dynamic linking errors and such and missing environment variables that should be added by wrapping.
>  - Probable protection against accidentally building the wrong version, for example when using an "old" hash in a fixed-output derivation.

With the `updateScript` now in place, accidentally building the wrong version doesn't become an issue in nixpkgs since FODs are now automatically updated.  The "0-" prefix is dealt with here as well.

Also, I tested building a "broken" version of ruffle (setting `dontWrapGApps = true;`) and the `versionCheckHook` as it currently stands does not catch the missing/corrupted dynamically linked deps on the ruffle side.

```shell
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version nightly-2025-03-18 in the output of the command /nix/store/gb134f33m7hfnway604z8zkbahgipyas-ruffle-0-nightly-2025-03-18/bin/ruffle --version
Ruffle 0.1.0-nightly (nightly-2025-03-18 2025-03-18)
Finished versionCheckPhase
```

Perhaps in the future we can have a stronger test hook for binary functionality (checking the exit code for ruffle if it fails, etc), but again, save that for a future PR when we aren't juggling all these other changes. 

In addition, as per `doc/stdenv/stdenv.chapter.md` regarding `versionCheckHook`

> It is highly recommended, for packages' sources that are not distributed with any tests, to at least use [`versionCheckHook`](#versioncheckhook) to test that the resulting executable is basically functional.

We run tests on ruffle via the checkPhase's cargo tests already, which in my current perspective already clears the bar for basic functionality. 

### TL;DR

`versionCheckHook` is unneeded and may make our package code more brittle (what if a different version of ruffle has a different method of showing versions?)

I'd be glad to discuss and think over ruffle integration tests, but not within this current PR. I encourage you to submit a PR after this gets merged so that we can solely focus on that aspect and be able to iterate on it without having to worry about anything else. 

I approve everything else, just not this bit for now. 

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index d962861152f2..42fd2a336f47 100644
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
@@ -112,13 +111,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     })
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  versionCheckProgramArg = [ "--version" ];
-  preVersionCheck = "export version=${lib.strings.removePrefix "0-" finalAttrs.version}";
-  doInstallCheck = true;
-
   passthru = {
     updateScript = lib.getExe (writeShellApplication {
       name = "ruffle-update";
```
