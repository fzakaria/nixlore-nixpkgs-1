From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Mon, 25 Nov 2024 18:36:09 +0000
Message-ID: <357830.rc1857168797@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1857160237@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1857160237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1857168797
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,281 @@
> [...]
> +          # merge secrets into main config
> +          yq eval-all "select(fileIndex == 0) * select(fileIndex == 1)" \
> +            "${configFile}" "$CREDENTIALS_DIRECTORY/SECRETS_FILE" > "${cfg.dataDir}/config.yml"
> +
> +          CONFIG_FILE="${cfg.dataDir}/config.yml"
> +        ''}
> +
> +        ${lib.getExe cfg.package} listen --config "$CONFIG_FILE"

I haven't tested that the `yq` expr does what I expect it to do. If you could give it a check that would be great :)
