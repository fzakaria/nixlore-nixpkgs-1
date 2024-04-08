From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lazygit: init
Date: Mon, 08 Apr 2024 17:28:58 +0000
Message-ID: <302559.rc1556182598@nixpkgs.nixlore.dev>
In-Reply-To: <302559.patch.89db988ed239@nixpkgs.nixlore.dev>
References: <302559@nixpkgs.nixlore.dev> <302559.patch.89db988ed239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302559#discussion_r1556182598
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lazygit.nix b/nixos/modules/programs/lazygit.nix
> @@ -0,0 +1,35 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +      etc."xdg/lazygit/config.yml".source = settingsFormat.generate "lazygit-config.yml" cfg.settings;

In the case where settings is `{ }`, the configuration file should not be generated.
