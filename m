From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 14:42:50 +0000
Message-ID: <401798.rc2068814068@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2067584514@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2067584514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2068814068
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,576 @@
> [...]
> +      preStart = ''
> +        if [ ! -f .version ]; then
> +          touch .version
> +        fi
> +
> +        if [ "${cfg.backendPackage.version}" != "$(cat .version)" ]; then
> +          ${getExe cfg.backendPackage} migrate
> +          ${getExe cfg.backendPackage} collectstatic --no-input --clear

There will be no relevant changes between build and runtime, and we can reuse build time results for most/all consumers, which we can't do for runtime.

Whether you push the results into a dedicated `static` output depends on whether that simplifies the resulting configuration.

I would therefore default to your first proposal.
