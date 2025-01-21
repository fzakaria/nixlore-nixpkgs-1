From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 10:58:05 +0000
Message-ID: <367433.rc1923511570@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1899163644@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1899163644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1923511570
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

> I also don't know a way to avoid the lib.mkForce here.

I think you'd have to turn `RuntimeDirectory` into a list in the phpfpm module. But I'm also fine with the `mkForce` here.

> Note that sadly RuntimeDirectoryPreserve=true as well as the mode also applies

`/run` is a tmpfs anyways, so it's not persisted across reboots. This still sucks, but at least we have a dedicated runtime directory for this, so this doesn't get leaked to other services, so I'm fine with this solution.

Resolving.
