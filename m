From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: print config file with line numbers to improve debugging
Date: Sun, 29 Jun 2025 20:34:43 +0000
Message-ID: <411578.rc2173907427@nixpkgs.nixlore.dev>
In-Reply-To: <411578.patch.14d4a883e8b1@nixpkgs.nixlore.dev>
References: <411578@nixpkgs.nixlore.dev> <411578.patch.14d4a883e8b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411578#discussion_r2173907427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
> @@ -85,6 +85,7 @@ in
>        derivationArgs.nativeBuildInputs = lib.optional cfg.checkConfig cfg.package;
>        checkPhase = optionalString cfg.checkConfig ''
>          ln -s $out bird.conf
> +        cat -n $out
>          ${cfg.preCheckConfig}
>          bird -d -p -c bird.conf

```suggestion
        ${cfg.preCheckConfig}
        bird -d -p -c bird.conf || { exit=$?; cat -n $out; exit $exit }
```
