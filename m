From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 03:03:58 +0000
Message-ID: <274052.rc1441231731@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441231731
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +    generators.toYAML { } (filterAttrs (_: v: v != null)
> +      (fold recursiveUpdate { } [ yamlConfig cfg.settings ])));
> +
> +  # these config files will be merged one after the other to build the final config
> +  configFiles = [
> +    "${pkgs.draupnir}/share/draupnir/config/default.yaml"
> +    moduleConfigFile
> +  ];

Does draupnir not have default values, or why do we need to merge our config into the default config?
