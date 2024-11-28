From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Thu, 28 Nov 2024 02:25:02 +0000
Message-ID: <310484.rc1861429584@nixpkgs.nixlore.dev>
In-Reply-To: <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.patch.cb9b3fd78877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1861429584
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -960,12 +979,16 @@ in {
>            (filter (x: x != null) (map (flip getAttr user) passwordOptions));
>        in optional (!unambiguousPasswordConfiguration) ''
>          The user '${user.name}' has multiple of the options
> -        `hashedPassword`, `password`, `hashedPasswordFile`, `initialPassword`
> -        & `initialHashedPassword` set to a non-null value.
> +        `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
> +        & `hashedPasswordFile` set to a non-null value.
>          The options silently discard others by the order of precedence

I guess this is not true because of the mutableUsers true/false difference, so the order of precedence isn't necessary as shown above. Would be nice to refer to a non-duplicated source of truth here as well, so maybe I'll add a separate variable with the order for mutable false/true text and then include that both in passwordDescription and here.. 

I also wonder if the order of precedence difference between mutableUsers true/false is intentional or accidental. If the former, I wonder who would know, and if the latter, I think it should just be changed for a future release so the orders are consistent?
