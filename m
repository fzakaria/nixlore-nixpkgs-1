From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: warn on ambiguous password settings
Date: Fri, 09 Feb 2024 15:40:52 +0000
Message-ID: <287506.rc1484491201@nixpkgs.nixlore.dev>
In-Reply-To: <287506.patch.f6954309e8f0@nixpkgs.nixlore.dev>
References: <287506@nixpkgs.nixlore.dev> <287506.patch.f6954309e8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287506#discussion_r1484491201
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -897,7 +896,26 @@ in {
> [...]
> +        ]));
> +      in optional (!unambiguousPasswordConfiguration) ''
> +        The user '${user.name}' has multiple of the options
> +        `hashedPassword`, `password`, `hashedPasswordFile`, `initialPassword`
> +        & `initialHashedPassword` set to a non-null value.
> +        The options silently discard others by the order of precedence
> +        given above which can lead to surprising results. To resolve this warning,
> +        set all of the options above to `null` except for at most one.

This sentence is a tounge-twister.
```suggestion
        given above which can lead to surprising results. To resolve this warning,
        set at most one of the options above to a non-`null` value.
```
