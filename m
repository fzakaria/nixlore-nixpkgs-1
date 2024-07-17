From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Wed, 17 Jul 2024 07:37:07 +0000
Message-ID: <314998.rc1680572957@nixpkgs.nixlore.dev>
In-Reply-To: <314998.patch.451812fb8263@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.patch.451812fb8263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1680572957
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -208,6 +227,11 @@ stdenv.mkDerivation (finalAttrs: {
>      for f in $out/bin/qemu-system-*; do
>        wrapGApp $f
>      done
> +  '' + lib.optionalString stdenv.hostPlatform.isStatic ''
> +    # HACK: Otherwise the result will have the entire buildinput closure

```suggestion
    # HACK: Otherwise the result will have the entire buildInputs closure
```
