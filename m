From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Sun, 29 Dec 2024 21:31:47 +0000
Message-ID: <367433.rc1899195920@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899163644@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899163644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1899195920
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

> I don't think this currently applies here but $RUNTIME_DIRECTORY has the pesky detail that you can technically specify multiple directories which will end up as /run/a:/run/b in the variable

Meh, makes perfect sense for a variable name in signular :/ 
but good point, I'll retract that.

> Yes sadly thats the case, briefly as root and then as nextcloud. I don't know phpfpm good enough to know what would happen if the service were rootless, but that would be much cleaner here

My main problem is that the runtime directory is used for each phpfpm service, i.e. each PHP application on the same host will have this in its runtime directory (sure, different user then, but this smells like a disaster waiting to happen).

But given that we can specify multiple runtime directories, wouldn't it be an option to add another directory to the phpfpm-nextcloud service and place the secrets into that dir?
