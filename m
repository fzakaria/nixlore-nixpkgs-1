From: "Gnuxie" <Gnuxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 18 Jan 2024 13:41:34 +0000
Message-ID: <274052.rc1457458212@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441231731@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441231731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1457458212
X-GitHub-Login: Gnuxie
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

It does have default values, don't do this please.
