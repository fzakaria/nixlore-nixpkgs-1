From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: allow install when config.php is empty
Date: Sat, 06 Jan 2024 15:39:17 +0000
Message-ID: <278669.rc1443787840@nixpkgs.nixlore.dev>
In-Reply-To: <278669.patch.1936ca4dae4f@nixpkgs.nixlore.dev>
References: <278669@nixpkgs.nixlore.dev> <278669.patch.1936ca4dae4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278669#discussion_r1443787840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -996,7 +996,7 @@ in {
>              ln -sf ${overrideConfig} ${datadir}/config/override.config.php
>  
>              # Do not install if already installed
> -            if [[ ! -e ${datadir}/config/config.php ]]; then
> +            if [[ ! -s ${datadir}/config/config.php ]]; then

Perhaps it's better to fail loudly in that case:

* if it's a fresh install with `config.php` existing, but being empty, that's clearly a user-error.
* if the file gets truncated for whatever reason on an existing install, the re-installing will cause a failure later on or even worse corrupt the installation even more. Also, I'm not sure if a config.php will be written even if the install fails, but in that case it's harder to trace the cause of the error (i.e. that the file _was_ truncated before).

Am I missing a case where this would be a better option?

I.e.
* if it exists and is empty -> exit 1
* if it doesn't exist -> install
