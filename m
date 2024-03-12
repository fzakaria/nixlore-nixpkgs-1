From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Tue, 12 Mar 2024 22:08:44 +0000
Message-ID: <290485.rc1522175446@nixpkgs.nixlore.dev>
In-Reply-To: <290485.rc1518875016@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.rc1518875016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1522175446
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -141,7 +141,14 @@ let
> [...]
>          curl -X POST ${curlAddressArgs "/rest/system/restart"}
>      fi
> -  '');
> +  ''
> +  +
> +  (lib.optionalString (cfg.guiPasswordFile != null) ''
> +     pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}") \
> +     curl -X PATCH --variable '%pw_bcrypt' --expand-json '{ "password": "{{pw_bcrypt}}" }' \

Thanks, that's a good point. -K i couldn't get working, I think in part because the curl here is actually a bash function that wraps real curl, but now that I think about it, I didn't try with just the one json argument in that file. I found curl allows variables from file though, which works for me and I think this resolves the issue about visibility in process listings.
