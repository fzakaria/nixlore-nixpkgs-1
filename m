From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Thu, 06 Feb 2025 08:39:27 +0000
Message-ID: <290485.rc1944316479@nixpkgs.nixlore.dev>
In-Reply-To: <290485.rc1877492792@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.rc1877492792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1944316479
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -141,7 +141,13 @@ let
> [...]
>          curl -X POST ${curlAddressArgs "/rest/system/restart"}
>      fi
> -  '');
> +  ''
> +  +
> +  (lib.optionalString (cfg.guiPasswordFile != null) ''
> +     ${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}" | tr -d "\n" >$RUNTIME_DIRECTORY/password_bcrypt
> +     curl -X PATCH --variable "pw_bcrypt@$RUNTIME_DIRECTORY/password_bcrypt" --expand-json '{ "password": "{{pw_bcrypt}}" }' ${curlAddressArgs "/rest/config/gui"}

I would assume that you'd want to change the password before syncthing restarts as well, so I think that could be a good change.
