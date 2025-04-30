From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 08:48:11 +0000
Message-ID: <401798.rc2068189661@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2067584514@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2067584514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2068189661
X-GitHub-Login: soyouzpanda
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

Well, I didn't know which of the solutions I'd found to choose from:

- collectstatic at buildtime and find a suitable place to copy files in the package (for example `$out/share/static`)
- collectstatic at buildtime and copy files into `$static` and add a entry to `outputs`
- collectstatic at runtime

There are these three options in nixpkgs, so hard to decide
