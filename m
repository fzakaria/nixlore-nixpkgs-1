From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: Support PIE mode on Linux
Date: Wed, 25 Sep 2024 23:15:01 +0000
Message-ID: <344325.rc1776090402@nixpkgs.nixlore.dev>
In-Reply-To: <344325.rc1774872849@nixpkgs.nixlore.dev>
References: <344325@nixpkgs.nixlore.dev> <344325.rc1774872849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344325#discussion_r1776090402
X-GitHub-Login: LunNova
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

Sorry, I misunderstood this badly.

Let me rephrase what you're suggesting to check if I understand:

pie on in stdenv + CGO_ENABLED: binary is compiled with relocation support, linked C libs are protected this way  
pie on in stdenv + !CGO_ENABLED: binary is compiled without relocation support, no C libs can be present to be vulnerable  
pie off in stdenv: no changes
