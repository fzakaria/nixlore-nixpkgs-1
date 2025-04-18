From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option
Date: Fri, 18 Apr 2025 15:03:14 +0000
Message-ID: <398717.rc2050747200@nixpkgs.nixlore.dev>
In-Reply-To: <398717.rc2043364369@nixpkgs.nixlore.dev>
References: <398717@nixpkgs.nixlore.dev> <398717.rc2043364369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398717#discussion_r2050747200
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -119,18 +142,19 @@ in
> [...]
> +            rm -rf "$out/share/fish"
>            '';
>          })
>        ];
>  
> -      variables = {
> -        DIRENV_CONFIG = "/etc/direnv";
> -        DIRENV_LOG_FORMAT = lib.mkIf cfg.silent "";

`DIRENV_LOG_FORMAT` is not necessary nor useful.

```
$ unset DIRENV_LOG_FORMAT

$ z lix                  

$ direnv status
direnv exec path /nix/store/7hhiy9awcws07p6bi6hfdb3vln1ws118-direnv-2.36.0/bin/direnv
DIRENV_CONFIG /etc/direnv
bash_path /nix/store/cvlbhhrvzfkjl2hrrzhq3vr5gzan1r60-bash-interactive-5.2p37/bin/bash
disable_stdin false
warn_timeout 0s
[snip...]
```
