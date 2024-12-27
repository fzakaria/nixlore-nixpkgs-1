From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 06:08:51 +0000
Message-ID: <368017.rc1898285669@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.931f637cfa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898285669
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,268 @@
> [...]
> +            description = ''
> +              Arguments to be passed to GameScope for the session.
> +            '';
> +          };
> +
> +          env = lib.mkOption {
> +            type = lib.types.attrsOf lib.types.str;
> +            default = {

I'm not sure if this is the best way to implement it, because when a user specifies custom env variables, they will *replace* existing ones instead of adding to them. I think we should move this out to `config` in something like:

```
{
  config = mkIf ... {
    programs.opengamepadui.gamescopeSession.env = { ... };
  };
}
```

That way, the default behavior of setting `programs.opengamepadui.gamescopeSession.env` would be addition and not replacement (which can be accomplished via `mkOverride`/`mkForce`)
