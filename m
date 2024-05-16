From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Thu, 16 May 2024 20:37:14 +0000
Message-ID: <311836.rc1604000076@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1604000076
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix b/pkgs/os-specific/bsd/netbsd/pkgs/makeMinimal.nix
> @@ -22,7 +23,9 @@ mkDerivation {
>  
>    postPatch = ''
>      patchShebangs $COMPONENT_PATH/configure
> -    ${make.postPatch}
> +
> +    # make needs this to pick up our sys make files
> +    export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\""

Can we use `appendToVar` here as well, for consistency?

```suggestion
    appendToVar NIX_CFLAGS_COMPILE -D_PATH_DEFSYSPATH="$out/share/mk"
```
