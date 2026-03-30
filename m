From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 10:36:12 +0000
Message-ID: <379544.rc3008954213@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3008954213
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/fex.nix b/nixos/modules/virtualisation/fex.nix
> @@ -0,0 +1,337 @@
> [...]
> +
> +      names = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;
> +        default = [ "${name}.so" ];
> +        defaultText = lib.literalExpression ''[ "‹name›.so" ]'';
> +        description = ''
> +          The possible names of the object file of this library. They will be
> +          prefixed with {option}`extraGuestPaths` and {option}`guestPackages`,

`guestRpath` and `guestNeeds` are identical for every library (`libstdc++.so.6` always added)

Just flagging it for visibility since it probably won't be correct for all thunks
