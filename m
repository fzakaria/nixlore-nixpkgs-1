From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: use envsubst instead of sed for reading environment variables
Date: Fri, 04 Jul 2025 19:59:02 +0000
Message-ID: <419149.rc2186054172@nixpkgs.nixlore.dev>
In-Reply-To: <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
References: <419149@nixpkgs.nixlore.dev> <419149.patch.ca88da9ce3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419149#discussion_r2186054172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -28,9 +28,8 @@ let
>      )
> 
>      # substitute environment variables
> -    env -0 | while IFS='=' read -r -d ''' n v; do
> -      sed "s#@$n@#$v#g" -i settings.yml
> -    done
> +    ${pkgs.envsubst}/bin/envsubst < settings.yml > settings_.yml
> +    mv settings_.yml settings.yml

```suggestion
    # write NixOS settings as JSON
    (
      umask 077
      ${pkgs.envsubst}/bin/envsubst < ${settingsFile} > settings.yml
    )
```
