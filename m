From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/misc/docker-registry: fix extraConfig docs
Date: Mon, 21 Oct 2024 11:49:58 +0000
Message-ID: <349495.rc1808638400@nixpkgs.nixlore.dev>
In-Reply-To: <349495.rc1807087611@nixpkgs.nixlore.dev>
References: <349495@nixpkgs.nixlore.dev> <349495.rc1807087611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349495#discussion_r1808638400
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -96,7 +96,12 @@ in {
> [...]
>      extraConfig = lib.mkOption {
>        description = ''
> -        Docker extra registry configuration via environment variables.
> +        Docker extra registry configuration.
> +      '';
> +      example = lib.literalExpression ''
> +        {
> +          log.level = "debug";

```
  services.dockerRegistry.enable = true;
  services.dockerRegistry.extraConfig = {
    log.level = "debug";
  };
```
I took a look at the generated config and it looks good to me:
```json
"log": {
  "fields": {
    "service": "registry"
  },
  "level": "debug"
},
```
