From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: hardening flags, package option, dataDir option
Date: Tue, 26 Mar 2024 07:34:36 +0000
Message-ID: <293830.rc1538708418@nixpkgs.nixlore.dev>
In-Reply-To: <293830.rc1533413462@nixpkgs.nixlore.dev>
References: <293830@nixpkgs.nixlore.dev> <293830.rc1533413462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293830#discussion_r1538708418
X-GitHub-Login: Rutherther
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

So I've changed the definition of `dataDir` to be path under /var/lib. From systemd manual it looks like it can be nested as well, just have to be inside of `/var/lib`. What do you think about this?
