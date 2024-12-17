From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Tue, 17 Dec 2024 12:48:40 +0000
Message-ID: <365890.rc1888465445@nixpkgs.nixlore.dev>
In-Reply-To: <365890.patch.70741d83804d@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev> <365890.patch.70741d83804d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#discussion_r1888465445
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -12,6 +12,7 @@ buildXenPackage.override { inherit python3Packages; } {
>        url = "https://lore.kernel.org/xen-devel/e2caa6648a0b6c429349a9826d8fbc4338222482.1733766758.git.andrii.sultanov@cloud.com/raw";
>        hash = "sha256-JC1ueXuC1Jdi2gtUsjOHmTeEx56zjotMMLde5vBonxc=";
>      })
> +    ./skip-qemu-check.patch

Since this is a generic patch that would affect any build of Xen on NixOS, we might need to bring back `genericPatches`.

I propose the following:
- In `pkgs/build-support/xen/default.nix`:
```diff
 {
   pname,
   branch ? lib.versions.majorMinor version,
   version,
   vendor ? "nixos",
   upstreamVersion ? version,
+  withGenericPatches ? true,
   withFlask ? false,
   withSeaBIOS ? true,
   withOVMF ? true,
   withIPXE ? true,
   rev,
   hash,
   patches ? [ ],
   meta ? { },
 }:
 
 let
   ...
+  genericPatches = [ ./0001-libxl-skip-qemu-check.patch ];
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version patches;
+  inherit pname version;
+ 
+  patches = optionals withGenericPatches genericPatches ++ patches;

```
