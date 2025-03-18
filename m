From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 11:00:21 +0000
Message-ID: <390869.rc2000773573@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000578757@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000578757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000773573
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nbfc-linux.nix b/nixos/modules/services/hardware/nbfc-linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = (cfg.configName == null) || (builtins.elem cfg.configName nbfcConfigList);
> +        message = "nbfc-linux: invalid configName: ${cfg.configName}";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ pkgs.nbfc-linux ];

i'm new to nixos - is there a better way of ensuring the `nbfc-linux` package is installed? this service depends on that package
