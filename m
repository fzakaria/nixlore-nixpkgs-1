From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Thu, 06 Nov 2025 08:40:25 +0000
Message-ID: <363209.rc2498025489@nixpkgs.nixlore.dev>
In-Reply-To: <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2498025489
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -893,29 +893,46 @@ in
> [...]
>            ''
> +            ${lib.strings.toShellVars { inherit lingeringUserNames nonLingeringUserNames; }}
> +
> +            user_configured () {
> +                # Use `id` to check if the user exists rather than checking the
> +                # NixOS configuration, as it may be that the user has been
> +                # manually configured, which is permitted if users.mutableUsers
> +                # is false (the default).

```suggestion
                # is true (the default).
```

This one is just inverted.
