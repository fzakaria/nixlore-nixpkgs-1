From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sat, 27 Dec 2025 22:47:02 +0000
Message-ID: <288926.rc2649363957@nixpkgs.nixlore.dev>
In-Reply-To: <288926.patch.cd179a77682b@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.patch.cd179a77682b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649363957
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -278,13 +278,35 @@ in
> [...]
> +            defaultInterfaces = lib.genAttrs cfg.defaultInterfaces (
> +              interface:
> +              lib.mapAttrs (
> +                option: _: cfg.${option} ++ cfg.interfaces.${interface}.${option} or [ ]
> +              ) commonOptions
> +            );
> +          in
> +          defaultInterface // cfg.interfaces // defaultInterfaces;

I think this would be much clearer as:

```nix
let
  defaultConfig = lib.mapAttrs (option: _: cfg.${option}) commonOptions;
in
lib.mkMerge (
  [ cfg.interfaces ]
  ++ lib.optional (cfg.defaultInterfaces == [ ]) { default = defaultConfig; }
  ++ lib.optional (cfg.defaultInterfaces != [ ]) (lib.genAttrs cfg.defaultInterfaces (_: defaultConfig))
);
```
