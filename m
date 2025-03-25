From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 18:07:47 +0000
Message-ID: <392837.rc2012672218@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.307b5c72d7f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012672218
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  options.services.displayManager.cosmic-greeter = {
> +    enable = lib.mkEnableOption "COSMIC greeter";
> +    package = lib.mkPackageOption pkgs "cosmic-greeter" { };
> +  };
> +
> +  config = lib.mkIf config.services.displayManager.cosmic-greeter.enable {

```suggestion
  config = lib.mkIf cfg.enable {
```
