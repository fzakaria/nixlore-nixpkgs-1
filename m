From: "div72" <div72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Wed, 17 Apr 2024 19:30:47 +0000
Message-ID: <290008.rc1569397734@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.86ae0fca93f4@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.86ae0fca93f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1569397734
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opengfw.nix b/nixos/modules/services/networking/opengfw.nix
> @@ -0,0 +1,353 @@
> [...]
> +      };
> +    };
> +
> +    users = {
> +      groups.${cfg.user} = {};
> +      users.${cfg.user} = {
> +        description = "opengfw user";
> +        isNormalUser = true;

Not sure why this is a normal user.
```suggestion
        isSystemUser = true;
```
