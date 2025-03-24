From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Mon, 24 Mar 2025 20:58:51 +0000
Message-ID: <392837.rc2010917602@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2010917602
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -0,0 +1,54 @@
> [...]
> +    thefossguy
> +  ];
> +
> +  options.services.displayManager.cosmic-greeter.enable = lib.mkEnableOption "COSMIC greeter";
> +
> +  config = lib.mkIf config.services.displayManager.cosmic-greeter.enable {
> +    services.greetd = {
> +      enable = lib.mkDefault true;

`greetd` can't be disabled (unless when using `lib.mkForce`), it is a requirement for `cosmic-greeter` to even work

```suggestion
      enable = true;
```
