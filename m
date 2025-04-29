From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 29 Apr 2025 22:46:51 +0000
Message-ID: <401798.rc2067540909@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2061097408@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2061097408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2067540909
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +
> +        if [ "${cfg.package.version}" != "$(cat .version)" ]; then
> +          ${getExe cfg.package} migrate && echo -n "${cfg.package.version}" > .version
> +        fi
> +      '';
> +
> +      script = ''
> +        ${pythonPreloadSecrets}

Wait until we have support for secret files and then use `serviceConfig.Environment`. We could even apply the patch temporarily to proceed now.
