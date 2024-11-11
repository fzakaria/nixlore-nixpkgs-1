From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Mon, 11 Nov 2024 16:55:03 +0000
Message-ID: <355087.rc1836962522@nixpkgs.nixlore.dev>
In-Reply-To: <355087.patch.84af416af626@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.patch.84af416af626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1836962522
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -142,43 +120,72 @@ let
> [...]
>      script = ''
> +      cd "${lockdir}"
>        GLOBIGNORE="${lib.concatStringsSep ":" concurrencyLockfiles}"
>        rm -f -- *
>        unset GLOBIGNORE
> 
>        xargs touch <<< "${toString concurrencyLockfiles}"
> +      cd -

It would be less error prone to use a subshell:
```suggestion
      (
            cd "${lockdir}"
            GLOBIGNORE="${lib.concatStringsSep ":" concurrencyLockfiles}"
            rm -f -- *
            unset GLOBIGNORE

            xargs touch <<< "${toString concurrencyLockfiles}"
      )
```
I think we can even remove this whole section: extra files are not a problem since this is in `/run`, and `wrapInFlock` will create the files automatically  (`exec` does it).
