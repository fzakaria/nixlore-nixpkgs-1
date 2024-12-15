From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Sun, 15 Dec 2024 04:18:15 +0000
Message-ID: <310484.rc1885483303@nixpkgs.nixlore.dev>
In-Reply-To: <310484.rc1880139211@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev> <310484.rc1880139211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1885483303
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

Hah.. there is indeed a rendering error I'll fix, but figured I'd note it down here anyway. Built with `nix-build nixos/release.nix -A manual.x86_64-linux` and checked the `options.html`:

> If the option users.mutableUsers is ``, then the order of precedence is as shown below, where values on the left are overridden by values on the right: initialHashedPassword -> hashedPassword -> initialPassword -> password -> hashedPasswordFile

> If the option users.mutableUsers is 1, then the order of precedence is as shown below, where values on the left are overridden by values on the right: initialHashedPassword -> initialPassword -> hashedPassword -> password -> hashedPasswordFile


Is because:
```
nix-repl> builtins.toString true
"1"

nix-repl> builtins.toString false
""
```
