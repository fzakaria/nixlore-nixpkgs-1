From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:28:24 +0000
Message-ID: <318727.rc1665259464@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665259464
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -269,30 +385,76 @@ in
> [...]
>              # Link all media except avatars
> -            for m in `find ${pkgs.seahub}/media/ -maxdepth 1 -not -name "avatars"`; do
> +            for m in `find ${seahub}/media/ -maxdepth 1 -not -name "avatars"`; do
>                ln -sf $m ${seahubDir}/media/
>              done
>              if [ ! -e "${seafRoot}/.seahubSecret" ]; then
> -                ${pkgs.seahub.python}/bin/python ${pkgs.seahub}/tools/secret_key_generator.py > ${seafRoot}/.seahubSecret
> +                ${python}/bin/python ${seahub}/tools/secret_key_generator.py > ${seafRoot}/.seahubSecret

```suggestion
                ${lib.getExe python} ${seahub}/tools/secret_key_generator.py > ${seafRoot}/.seahubSecret
```
