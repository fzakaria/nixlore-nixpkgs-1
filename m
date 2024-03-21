From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: hardening flags, package option, dataDir option
Date: Thu, 21 Mar 2024 08:20:29 +0000
Message-ID: <293830.rc1533413462@nixpkgs.nixlore.dev>
In-Reply-To: <293830.patch.2289d71789e5@nixpkgs.nixlore.dev>
References: <293830@nixpkgs.nixlore.dev> <293830.patch.2289d71789e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293830#discussion_r1533413462
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
> @@ -157,35 +215,46 @@ in {
> [...]
> +        UMask = 0027;
>  
>          DynamicUser = true;
> -        PrivateTmp = true;
> -        WorkingDirectory = pkgs.mautrix-telegram; # necessary for the database migration scripts to be found
> +        WorkingDirectory = pkg; # necessary for the database migration scripts to be found
> +        ReadWritePaths = dataDir;
>          StateDirectory = baseNameOf dataDir;

Is it really a good idea to specify the full path of `dataDir` and not just the directory name in `/var/lib`? When `dataDir` is set to a path outside of `/var/lib/`, say for example `/path/to/wa`, then this `StateDirectory` setting will still create `/var/lib/wa` (which will be empty and unused) while `/path/to/wa` will not automatically be created. This will probably cause some problems unless worked around manually with extra effort.
