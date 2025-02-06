From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Thu, 06 Feb 2025 08:58:40 +0000
Message-ID: <290485.rc1944345544@nixpkgs.nixlore.dev>
In-Reply-To: <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1944345544
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -141,7 +141,13 @@ let
>         ${jq} -e .requiresRestart > /dev/null; then
>          curl -X POST ${curlAddressArgs "/rest/system/restart"}
>      fi
> -  '');
> +  ''
> +  +

nit, doesn't have to be this exact comment but adding something akin to the others in the module would be good:
```suggestion
  +
  /* Now we hash the contents of guiPasswordFile and use the result to update the gui password */
```
