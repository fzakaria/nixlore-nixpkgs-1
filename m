From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Wed, 25 Sep 2024 09:17:05 +0000
Message-ID: <344325.rc1774872849@nixpkgs.nixlore.dev>
In-Reply-To: <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.patch.5b41d6257f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1774872849
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -175,10 +180,14 @@ in
>          (lib.optional (!finalAttrs.proxyVendor) "-mod=vendor")
>        ++ lib.warnIf (builtins.elem "-trimpath" GOFLAGS) "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
>          (lib.optional (!allowGoReference) "-trimpath");
> -    inherit CGO_ENABLED enableParallelBuilding GO111MODULE GOTOOLCHAIN;
> +    inherit enableParallelBuilding GO111MODULE GOTOOLCHAIN;
> +
> +    CGO_ENABLED = linuxGnuPie || CGO_ENABLED;

I'm really not sure about this one. As far as I understand, you plan is to enable PIE by default in stdenv, right? So that would mean we are always building with CGO_ENABLED as default. I don't think that's worth it. I'd only enable PIE in case CGO is enabled but respect when CGO is disabled. The [security benefit of PIE in Go is minimal](https://groups.google.com/g/golang-nuts/c/cXhRsmNsMwo).
