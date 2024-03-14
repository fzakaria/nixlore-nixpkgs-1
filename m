From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: use explicit name imports in `lib/generators.nix`
Date: Thu, 14 Mar 2024 19:59:55 +0000
Message-ID: <293901.rc1525423577@nixpkgs.nixlore.dev>
In-Reply-To: <293901.rc1525395621@nixpkgs.nixlore.dev>
References: <293901@nixpkgs.nixlore.dev> <293901.rc1525395621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293901#discussion_r1525423577
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -14,29 +14,81 @@
> [...]
> -in
>  
> -rec {
> +let
> +  inherit (lib)
> +    addErrorContext
> +    assertMsg
> +    attrNames

Discussed [on Matrix](https://matrix.to/#/!djTaTBQyWEPRQxrPTb:nixos.org/$jWTFrysx9Y8swFg5ejBb_ba2eVpoFgwVAgb5YesCcqI?via=nixos.org&via=matrix.org&via=nixos.dev), let's use the ones from `lib`. While I did do it the other way around in [`lib.fileset`](https://github.com/NixOS/nixpkgs/blob/master/lib/fileset/default.nix#L101), I think it should just be consistent within the same file for now.
