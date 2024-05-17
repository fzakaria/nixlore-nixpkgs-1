From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Fri, 17 May 2024 08:25:36 +0000
Message-ID: <312210.rc1604546102@nixpkgs.nixlore.dev>
In-Reply-To: <312210.patch.3544cfef4869@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev> <312210.patch.3544cfef4869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#discussion_r1604546102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -22,20 +23,23 @@ in
> [...]
> +          assertion = cfg.screenrc != null -> cfg.enable;
> +          message = "`programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true";
> +        }
> +      ];
> +    })
> +    (lib.mkIf cfg.enable {
> +      environment.etc.screenrc = {
> +        enable = cfg.screenrc != null;

```suggestion
```
