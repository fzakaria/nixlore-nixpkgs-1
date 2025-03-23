From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: init module
Date: Sun, 23 Mar 2025 10:45:59 +0000
Message-ID: <392018.rc2009075139@nixpkgs.nixlore.dev>
In-Reply-To: <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
References: <392018@nixpkgs.nixlore.dev> <392018.patch.cadf4cfc8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392018#discussion_r2009075139
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -0,0 +1,314 @@
> [...]
> +  ...
> +}:
> +let
> +  inherit (lib) types;
> +  jsonFormat = pkgs.formats.json { };
> +
> +  cfg = config.services.anubis;
> +  enabledInstances = (lib.filterAttrs (_: conf: conf.enable) cfg.instances);

```suggestion
  enabledInstances = lib.filterAttrs (_: conf: conf.enable) cfg.instances;
```
