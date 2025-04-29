From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 29 Apr 2025 22:44:41 +0000
Message-ID: <401798.rc2067535768@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2061097408@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2061097408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2067535768
X-GitHub-Login: soyouzpanda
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

After testing, it appears to me that exported variables in preStart cannot be used in ExecStart script. How do you want to process?
