From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 11:05:49 +0000
Message-ID: <367433.rc1923523683@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899163644@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899163644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1923523683
X-GitHub-Login: networkException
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

> I think you'd have to turn `RuntimeDirectory` into a list in the phpfpm module. But I'm also fine with the `mkForce` here.

I think I'd still need to force override the directive because appending to the list isn't really possible here. I could add a module option to phpfpm maybe?
