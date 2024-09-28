From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 28 Sep 2024 23:11:41 +0000
Message-ID: <318727.rc1779815366@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1779807416@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1779807416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1779815366
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -162,137 +299,250 @@ in
> [...]
>                  exit 1
>              fi
>            '';
> +
> +          postStart = ''
> +            # Fix unix socket permissions
> +            host="${cfg.seafileSettings.fileserver.host}"
> +            if [[ "''${host:0:5}" =~ ^unix:.* ]]; then

I don't know why I didn't do it that way first, it's much cleaner now. I also made the nixos test use this codepath now.
