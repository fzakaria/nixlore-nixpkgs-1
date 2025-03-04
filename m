From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Tue, 04 Mar 2025 04:36:33 +0000
Message-ID: <380894.rc1978593658@nixpkgs.nixlore.dev>
In-Reply-To: <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1978593658
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -378,6 +379,15 @@ in
>          [here](https://caddyserver.com/docs/caddyfile/concepts#environment-variables)
>        '';
>      };
> +
> +    validateConfigFile = mkOption {
> +      type = types.bool;
> +      default = true;

```suggestion
      default = lib.versionAtLeast config.system.stateVersion "25.05";
```

so only new installations will be affected?
