From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Thu, 09 May 2024 13:51:55 +0000
Message-ID: <305586.rc1595483219@nixpkgs.nixlore.dev>
In-Reply-To: <305586.patch.aff1950a3f9f@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.patch.aff1950a3f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1595483219
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/private-gpt.nix b/nixos/modules/services/misc/private-gpt.nix
> @@ -0,0 +1,121 @@
> [...]
> +          config = format.generate "settings-local.yaml" (cfg.settings // { server.env_name = "local"; });
> +        in
> +        ''
> +          mkdir -p ${cfg.stateDir}/{settings,huggingface,matplotlib,tiktoken_cache}
> +          cp ${cfg.package.cl100k_base.tiktoken} ${cfg.stateDir}/tiktoken_cache/9b5ad71b2ce5302211f9c61530b329a4922fc6a4
> +          cp ${pkgs.python3Packages.private-gpt}/${pkgs.python3.sitePackages}/private_gpt/settings.yaml ${cfg.stateDir}/settings/settings.yaml
> +          cp "${config}" "${cfg.stateDir}/settings/settings-local.yaml"
> +          chmod 600 "${cfg.stateDir}/settings/settings-local.yaml"

I believe this is not really needed, I'm using `dynamicUser` and `privateUser` directive.
