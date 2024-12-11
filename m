From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeema: 1.12.0 -> 1.12.1
Date: Wed, 11 Dec 2024 18:02:24 +0000
Message-ID: <361282.rc1880668599@nixpkgs.nixlore.dev>
In-Reply-To: <361282.patch.805fbcb12df6@nixpkgs.nixlore.dev>
References: <361282@nixpkgs.nixlore.dev> <361282.patch.805fbcb12df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361282#discussion_r1880668599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeema/package.nix b/pkgs/by-name/sk/skeema/package.nix
> @@ -1,33 +1,43 @@
> [...]
> +    "-w"
> +  ];
>  
>    preCheck = ''
>      # Fix tests expecting /usr/bin/printf and /bin/echo
>      substituteInPlace skeema_cmd_test.go \
> -      --replace /usr/bin/printf "${coreutils}/bin/printf"
> +      --replace-warn /usr/bin/printf "${coreutils}/bin/printf"

```suggestion
      --replace-fail /usr/bin/printf "${coreutils}/bin/printf"
```
Same for all below
