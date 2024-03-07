From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 07 Mar 2024 15:33:43 +0000
Message-ID: <293817.rc1516370411@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1514925488@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1514925488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1516370411
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/your_spotify.nix b/nixos/modules/services/web-apps/your_spotify.nix
> @@ -0,0 +1,186 @@
> [...]
> +        export SPOTIFY_SECRET=$(< "$CREDENTIALS_DIRECTORY/SPOTIFY_SECRET")
> +        ${pkgs.your_spotify}/bin/your_spotify_migrate
> +        exec ${pkgs.your_spotify}/bin/your_spotify_server
> +      '';
> +      serviceConfig = {
> +        User = "your_spotify";
> +        Group = "your_spotify";
> +        DynamicUser = true;

It might be a bit more complicated but even without DynamicUser you would need to use some sort of indirection to prevent the secret from ending up in the nix-store. And the current way prevents you from having to write an environment file yourself and you don't hide which variables are set by the secret.
