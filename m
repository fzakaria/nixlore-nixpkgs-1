From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Sat, 20 Jul 2024 20:05:22 +0000
Message-ID: <326306.rc1685528861@nixpkgs.nixlore.dev>
In-Reply-To: <326306.rc1675992985@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev> <326306.rc1675992985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#discussion_r1685528861
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -189,6 +189,19 @@ in
>                '';
>              };
>  
> +            passwordFile = mkOption {
> +              type = with lib.types; nullOr path;

> I don't think it's a good idea to use a syntax construct with the intention of copying sources into the store to specify secrets.

Could you elaborate on what you mean by this?

There is no intention to copy the secret to the Nix store here whatsoever; exactly the opposite is the case. The `apply` prevents having the specified path being brought into the Nix store even if you declare it as a path literal which would otherwise be a shot in the foot.

There is likely a way you could still break this but it at least covers the trivial case.

> It may be implemented correctly here, but there are still enough other wrongly implemented options out there where this is a footgun.

I'd love a more generic solution but it simply doesn't exist yet and there doesn't appear to have been any progress on that in the past few years.

> The only benefit I see by using the path-type is that we get some kind of validation for free[1] from the Nix parser when using the literal path syntax (the variant of the path-type that I have an issue with to be clear). Personally, I think it's much better to force a string there and then do a `check = x: builtins.substring 0 1 (toString x) == "/"` as it's the case for the string-case in `types.path`.
>
> Is there any other benefit you have in mind?

Nope, merely that the value passed should look like a path. `types.path` is little more than that check anyways and having it be a `types.str` would cause a type error if a path was passed which would be an even better behaviour.
