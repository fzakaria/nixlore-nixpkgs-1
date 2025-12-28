From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sun, 28 Dec 2025 19:30:33 +0000
Message-ID: <288926.rc2649885440@nixpkgs.nixlore.dev>
In-Reply-To: <288926.rc2649363957@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.rc2649363957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649885440
X-GitHub-Login: JManch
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

Unfortunately I don't think it's possible to use `mkMerge` in default option values. Guess I could configure `allInterfaces` in the `config` block like this:

```nix
networking.firewall.allInterfaces =
  let
    defaultConfig = lib.mapAttrs (option: _: cfg.${option}) commonOptions;
  in
  lib.mkMerge (
    lib.optional (cfg.defaultInterfaces == [ ]) { default = defaultConfig; }
    ++ [ cfg.interfaces ]
    ++ [ (lib.genAttrs cfg.defaultInterfaces (_: defaultConfig)) ]
  );
```

But I'm not sure this is preferable as it splits things up and the `allInterfaces` value would no longer have `mkDefault` ranking (not sure this matters)
