From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 29 Dec 2024 17:00:03 +0000
Message-ID: <367433.rc1899164339@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899163644@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899163644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1899164339
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1064,6 +1111,21 @@ in {
> [...]
> +          # FIXME: We use a hack to make the credential files readable by the nextcloud
> +          #        user by copying them somewhere else and overriding CREDENTIALS_DIRECTORY
> +          #        for php. This is currently necessary as the unit runs as root.
> +          preStart = ''
> +            umask 0077
> +            # NOTE: The phpfpm runtime directory is currently preserved
> +            #       between restarts.
> +            rm -rf /run/phpfpm/nextcloud-credentials/

Also... doesn't this mean that other phpfpm instances can see these values (even though only readable as root, so not from PHP code)?
