From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 17 Mar 2025 13:58:21 +0000
Message-ID: <386167.rc1998795264@nixpkgs.nixlore.dev>
In-Reply-To: <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev> <386167.patch.e63f075ad8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#discussion_r1998795264
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -7,14 +7,26 @@
> [...]
>    # SECRET_KEY through an env file
>    env =
>      {
>        GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
>        DEBUG = "0";
>        DEBUG_TOOLBAR = "0";
> -      MEDIA_ROOT = "/var/lib/tandoor-recipes";
> +      MEDIA_ROOT = mediaRoot;

This might get overriden by `cfg.extraConfig` config

I think an elegant way to handle this is to set the env var like this in `config`:

```nix
let
  ...

  useNewMediaRoot = lib.versionAtLeast config.system.stateVersion "25.05";
in
  {
  ...
  config = {
    ...

    services.tandoor-recipes.extraConfig.MEDIA_ROOT = lib.mkDefault (lib.mkMerge [
      (lib.mkIf useNewMediaRoot "${stateDir}/media")
      (lib.mkIf (!useNewMediaRoot) "${stateDir}")
    ]);
  };
}
```

Then you could document this behavior in the `default` value of `services.tandoor-recipes.extraConfig`

By doing it this way, we fully rely on the module system to do its job and won't have to deal with variables ourselves.

I think the mkDefault + mkMerge + mkIf combo doesn't look the greatest here, but I don't think we can make it much nicer
