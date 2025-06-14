From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Sat, 14 Jun 2025 21:33:48 +0000
Message-ID: <414337.rc2147341459@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2147341459
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,89 @@
> [...]
> +          assertion = cfg.${opt} != null;
> +          message = "services.newt.${opt} must be provided when Newt is enabled.";
> +        })
> +        [
> +          "secretFile"
> +          "id"
> +          "endpoint"
> +        ];

```suggestion
        (builtins.attrNames cfg);
```
For consistency with your changes to the Pangolin module.
