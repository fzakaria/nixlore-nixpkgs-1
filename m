From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Mon, 03 Feb 2025 20:54:27 +0000
Message-ID: <366190.rc1940010745@nixpkgs.nixlore.dev>
In-Reply-To: <366190.patch.5abb11bbe70c@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.patch.5abb11bbe70c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1940010745
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -68,36 +69,38 @@ in
> [...]
>        checkPhase = optionalString cfg.checkConfig ''
> -        ln -s $out bird2.conf
> +        ln -s $out bird.conf
>          ${cfg.preCheckConfig}
> -        ${pkgs.buildPackages.bird}/bin/bird -d -p -c bird2.conf
> +        ${pkgs.buildPackages.bird}/bin/bird -d -p -c bird.conf
>        '';
>      };

I think the package option should be used here. I don't know hot this should be handled in regard to cross compilation.

I've tested the behavior in a repl and this should work.
```nix
    environment.etc."bird/bird.conf".source = pkgs.writeTextFile {
      name = "bird";
      text = cfg.config;
      derivationArgs.nativeBuildInputs = lib.optional cfg.checkConfig cfg.package;
      checkPhase = optionalString cfg.checkConfig ''
        ln -s $out bird.conf
        ${cfg.preCheckConfig}
        bird -d -p -c bird.conf
      '';
    };
```
