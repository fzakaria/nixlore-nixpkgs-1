From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 08 Oct 2024 16:06:19 +0000
Message-ID: <344665.rc1792152610@nixpkgs.nixlore.dev>
In-Reply-To: <344665.patch.724f9699a572@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev> <344665.patch.724f9699a572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#discussion_r1792152610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -171,12 +171,23 @@ let
>        export HOSTAR=$AR_FOR_BUILD
>        export HOSTLD=$LD_FOR_BUILD
>  
> +      # Absolute paths for tools avoid any PATH-clobbering issues.
> +      export CC=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc

```suggestion
      export CC=${lib.getExe' stdenv.cc "${stdenv.cc.targetPrefix}cc"}
```
is that any better? not sure
