From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: add and update dependencies
Date: Sat, 24 May 2025 16:51:21 +0000
Message-ID: <408544.rc2105883798@nixpkgs.nixlore.dev>
In-Reply-To: <408544.rc2101083187@nixpkgs.nixlore.dev>
References: <408544@nixpkgs.nixlore.dev> <408544.rc2101083187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408544#discussion_r2105883798
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -25,11 +27,14 @@ flutter327.buildFlutterApplication rec {
>      gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good
>      gst_all_1.gst-plugins-bad
> +    killall
> +    piper-tts

If i replace the line with this one (i display the evulation of `piper-tts` instead of `lib.getExe piper-tts`)
```sh
    ln --symbolic ${lib.getExe (lib.debug.traceVal piper-tts)} $out/bin/piper
```
And then rebuild
```sh
nix build '.#pied'
```
I get this long output
I truncated it to avoid the GitHub message : `Body bytesize is larger than MYSQL unicode blob limit`
```txt
warning: Git tree '/home/pinage404/Project/nixpkgs' is dirty
trace: { NIX_CFLAGS_COMPILE = «thunk»; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = «thunk»; buildInputs = «thunk»; builder = «thunk»; cmakeFlags = «thunk»; configureFlags = «thunk»; depsBuildBuild = «thunk»; depsBuildBuildPropagated = «thunk»; depsBuildTarget = «thunk»; depsBuildTargetPropagated = «thunk»; depsHostHost = «thunk»; depsHostHostPropagated = «thunk»; depsTargetTarget = «thunk»; depsTargetTargetPropagated = «thunk»; doCheck = «thunk»; doInstallCheck = «thunk»; drvAttrs = { NIX_CFLAGS_COMPILE = «thunk»; __ignoreNulls = true; __structuredAttrs = false; args = «thunk»; buildInputs = «thunk»; builder = «thunk»; cmakeFlags = «thunk»; configureFlags = «thunk»; depsBuildBuild = «thunk»; depsBuildBuildPropagated = «thunk»; depsBuildTarget = «thunk»; depsBuildTargetPropagated = «thunk»; depsHostHost = «thunk»; depsHostHostPropagated = «thunk»; depsTargetTarget = «thunk»; depsTargetTargetPropagated = «thunk»; doCheck = «thunk»; doInstallCheck = «thunk»; installPhase = "runHook preInstall\n\nmkdir -p $out/bin\ninstall -m 0755 piper $out/bin\n\nrunHook postInstall\n"; mesonFlags = «thunk»; name = «thunk»; nativeBuildInputs = «thunk»; outputs = [ "out" ]; patches = [ ]; pname = "piper";

/* truncated */

out = «thunk»; outPath = «thunk»; outputName = "out"; outputs = «repeated»; override = «thunk»; overrideAttrs = «thunk»; overrideDerivation = «thunk»; passthru = { tests = «thunk»; }; patches = [ ]; pname = "piper"; propagatedBuildInputs = «thunk»; propagatedNativeBuildInputs = «thunk»; src = «thunk»; stdenv = «repeated»; strictDeps = «thunk»; system = «thunk»; tests = «thunk»; type = "derivation"; userHook = «thunk»; version = "2023.11.14-2"; }
```
Which looks like a derivation (or package, i don't know the differences in the nix ecosystem)

`getExe` takes this derivation, and gives it to `getExe'`, which calls `getBin` (that calls `getOuput`)  and append the `mainProgram` to this path

`getExe`
https://github.com/NixOS/nixpkgs/blob/c26cfcca93adcd5ec6fd2ef97a0611512d7bc8cd/lib/meta.nix#L432

`getExe'`
https://github.com/NixOS/nixpkgs/blob/c26cfcca93adcd5ec6fd2ef97a0611512d7bc8cd/lib/meta.nix#L486

`getBin`
https://github.com/NixOS/nixpkgs/blob/c26cfcca93adcd5ec6fd2ef97a0611512d7bc8cd/lib/attrsets.nix#L1815

`getOuput`
https://github.com/NixOS/nixpkgs/blob/c26cfcca93adcd5ec6fd2ef97a0611512d7bc8cd/lib/attrsets.nix#L1744

`mainProgram` of `piper-tts`
https://github.com/NixOS/nixpkgs/blob/c26cfcca93adcd5ec6fd2ef97a0611512d7bc8cd/pkgs/tools/audio/piper/default.nix#L74

I suppose that it doesn't need to check that the path exists, because the role of the derivation of `piper-tts` is to produce a derivation that build this path, if the build of `piper-tts` fails the build of `pied` would also fails (atomic build)
