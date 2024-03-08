From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Fri, 08 Mar 2024 07:32:40 +0000
Message-ID: <290485.rc1517330776@nixpkgs.nixlore.dev>
In-Reply-To: <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1517330776
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -141,7 +141,14 @@ let
>         ${jq} -e .requiresRestart > /dev/null; then
>          curl -X POST ${curlAddressArgs "/rest/system/restart"}
>      fi
> -  '');
> +  ''
> +  +
> +  (lib.optionalString (cfg.guiPasswordFile != null) ''
> +     pw_bcrypt=$(${pkgs.mkpasswd}/bin/mkpasswd -m bcrypt --stdin <"${cfg.guiPasswordFile}") \

I think line continuation (`\`) is not needed here, and on the next line, where it is needed, perhaps indent the continued line? (I first read it as 3 separate lines and got confused.)
