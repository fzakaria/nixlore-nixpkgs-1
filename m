From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 19:53:49 +0000
Message-ID: <370450.rc1902115948@nixpkgs.nixlore.dev>
In-Reply-To: <370450.patch.99947385e7c2@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.patch.99947385e7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1902115948
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -64,17 +106,20 @@ buildGoModule rec {
> [...]
> +    cp -r ${src}/server/i18n/* $out/i18n/
> +    cp -r ${src}/server/fonts/* $out/fonts/
> +    cp -r ${src}/server/templates/* $out/templates/
> +    OUTPUT_CONFIG=$out/config/config.json \
> +      ${go}/bin/go run -tags production ./scripts/config_generator
>  
>      # For some reason a bunch of these files are executable
>      find $out/{client,i18n,fonts,templates,config} -type f -exec chmod -x {} \;

Is this still necessary? It was for a few old prebuilds but this may have fixed it.
