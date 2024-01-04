From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 02:58:53 +0000
Message-ID: <274052.rc1441228813@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441228813
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    pantalaimon = {
> +      inherit (cfg.pantalaimon) username;
> +
> +      use = cfg.pantalaimon.enable;
> +      password = "@PANTALAIMON_PASSWORD@"; # will be replaced in "generateConfig"
> +    };
> +  };

Instead of generating the `yamlConfig` like that, the `settings` option should use the freeformType for the yaml format, and not do any magic up here.

https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-1

The yaml keys should become the options exposed through the module.
