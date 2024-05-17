From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Fri, 17 May 2024 08:25:15 +0000
Message-ID: <312210.rc1604545654@nixpkgs.nixlore.dev>
In-Reply-To: <312210.patch.3544cfef4869@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev> <312210.patch.3544cfef4869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#discussion_r1604545654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -22,20 +23,23 @@ in
> [...]
> +      # TODO: Added in 24.05, remove before 24.11
> +      assertions = [
> +        {
> +          assertion = cfg.screenrc != null -> cfg.enable;
> +          message = "`programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true";
> +        }
> +      ];
> +    })

```suggestion
    {
      # TODO: Added in 24.05, remove before 24.11
      assertions = [
        {
          assertion = cfg.screenrc != null -> cfg.enable;
          message = "`programs.screen.screenrc` has been configured, but `programs.screen.enable` is not true";
        }
      ];
    }
```
Having a condition around a hardcoded true or false, can always be reduced
