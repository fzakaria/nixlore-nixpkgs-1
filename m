From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs-flake: enable flakes in systems built from flakes, make ISO behave well
Date: Mon, 20 Jan 2025 00:23:23 +0000
Message-ID: <374460.rc1921669669@nixpkgs.nixlore.dev>
In-Reply-To: <374460.patch.cee59bf4e3ff@nixpkgs.nixlore.dev>
References: <374460@nixpkgs.nixlore.dev> <374460.patch.cee59bf4e3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374460#discussion_r1921669669
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
> @@ -106,6 +106,12 @@ in
> [...]
>            ++ lib.optional config.nix.channel.enable "/nix/var/nix/profiles/per-user/root/channels"
>          );
> +        # Nix will not accept a NIX_PATH with `flake:foo` in it unless flakes
> +        # are enabled in the resulting configuration, and this is kind of surprising behaviour.
> +        nix.settings.experimental-features = lib.mkDefault [
> +          "nix-command"
> +          "flakes"
> +        ];

At the very least there should also be an assertion to go with this, as it's quite easy to break

```
nix-repl> testSystem = lib.nixosSystem { modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; nix.settings.experimental-features = [ "auto-allocate-uids" ]; } ]; }

nix-repl> testSystem.config.nix.settings.experimental-features
[ "auto-allocate-uids" ]
```

...Though I am still sorta hesitant to the idea of enabling this by default on all systems that are built in a Flake. It's a bit of a sneaky change and could easily allow behavior that's unwanted on specific systems; maybe add something in the release notes?

Pointing only the channel to a symlink as mentioned above would be preferrable to avoid this entirely, but not a blocker
