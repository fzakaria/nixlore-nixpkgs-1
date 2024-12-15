From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Sun, 15 Dec 2024 03:47:25 +0000
Message-ID: <310484.rc1885477363@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1880139211@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1880139211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1885477363
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -53,37 +53,80 @@ let
> [...]
> +  '';
> +
> +  overrideOrderText = isMutable: ''
> +    If the option {option}`users.mutableUsers` is
> +    `${builtins.toString isMutable}`, then the order of precedence is as shown
> +    below, where values on the left are overridden by values on the right:
> +
> +    ${if isMutable then overrideOrderMutable else overrideOrderImmutable}

I've rebased with new commits following the contribution guideline and at the same time I _think_ I addressed this suggestion, but please take a look at confirm it's what you wanted. 

I will look into how to actually generate the new docs from nixpkgs, so I can confirm things are formatted sanely.
