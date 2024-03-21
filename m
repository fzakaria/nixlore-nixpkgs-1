From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: hardening flags, package option, dataDir option
Date: Thu, 21 Mar 2024 20:12:40 +0000
Message-ID: <293830.rc1534616271@nixpkgs.nixlore.dev>
In-Reply-To: <293830.rc1533413462@nixpkgs.nixlore.dev>
References: <293830@nixpkgs.nixlore.dev> <293830.rc1533413462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293830#discussion_r1534616271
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

Hm. That's right. Yes, I suppose dataDir could be made to always be under /var/lib as you suggested.
