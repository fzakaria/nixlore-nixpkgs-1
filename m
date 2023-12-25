From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pgadmin: add passwordLength setting and check
Date: Mon, 25 Dec 2023 21:51:06 +0000
Message-ID: <270876.rc1436157352@nixpkgs.nixlore.dev>
In-Reply-To: <270876.patch.bc21d288f4f0@nixpkgs.nixlore.dev>
References: <270876@nixpkgs.nixlore.dev> <270876.patch.bc21d288f4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270876#discussion_r1436157352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -139,6 +147,15 @@ in
> [...]
> +        # and presenting a hard to find error message
> +        # see https://github.com/NixOS/nixpkgs/issues/270624
> +        PW_LENGTH=$(wc -m < ${escapeShellArg cfg.initialPasswordFile})
> +        if [ $PW_LENGTH -lt ${toString cfg.passwordLength} ]
> +          then
> +            echo "Password must be at least ${toString cfg.passwordLength} characters long"
> +            exit 1
> +        fi

```suggestion
        if [ $PW_LENGTH -lt ${toString cfg.passwordLength} ]; then
          echo "Password must be at least ${toString cfg.passwordLength} characters long"
          exit 1
        fi
```
