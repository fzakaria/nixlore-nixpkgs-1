From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Mon, 25 Nov 2024 18:28:19 +0000
Message-ID: <357830.rc1857160237@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1857160237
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

```suggestion
        install -m 600 ${configFile} $STATE_DIRECTORY/config.yml
        
        ${lib.optionalString (cfg.smtpPasswordFile != null) ''
          # merge password into main config 
          yq -i "smtp.password = load(env(CREDENTIALS_DIRECTORY) + "SECRETS_FILE") \
            "$STATE_DIRECTORY/config.yml"
        ''}

        ${lib.getExe cfg.package} listen --config "$STATE_DIRECTORY/config.yml"
```

Let's always keep the config into `/var/lib/omnom` otherwise things are going to get confusing :)

I've also modified the `yq` expr to only insert the SMTP password, this also make the secret management a bit simpler as folks only have to have the password in the file not a whole yaml structure.
