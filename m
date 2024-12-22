From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:03:42 +0000
Message-ID: <330567.rc1894980231@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1861307355@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1861307355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894980231
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -339,7 +342,7 @@ let
>        idrisPackages = packagePlatforms pkgs.idrisPackages;
>        agdaPackages = packagePlatforms pkgs.agdaPackages;
>  
> -      pkgsLLVM.stdenv = [ "x86_64-linux" "aarch64-linux" ];
> +      pkgsLLVM = packagePlatformsExclude [ "aarch64-darwin" "x86_64-darwin" ] pkgs.pkgsLLVM;

We can see the effect here:

```
building '/nix/store/69swchsclvgngpjyspki23sg4wip55np-nixpkgs-eval-x86_64-linux.drv'...
System: x86_64-linux
Cores: 4
Attribute count: 180583
Chunk size: 10000
Chunk count: 19
```

The linux eval jobs now evaluate 180k instead of 90k packages.

I was thinking that we could evaluate those package sets as different CI jobs - but evaluation time seems to be only slightly higher than before, so maybe that's not needed and in fact more efficient.
