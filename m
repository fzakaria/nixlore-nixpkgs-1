From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Wed, 06 Mar 2024 17:54:08 +0000
Message-ID: <293817.rc1514925488@nixpkgs.nixlore.dev>
In-Reply-To: <293817.patch.77a6460e741a@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.patch.77a6460e741a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1514925488
X-GitHub-Login: SuperSandro2000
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

Using DynamicUser makes configuring the ownership of secrets more complicated. We can probably avoid the export earlier when using a real user.
