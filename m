From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: init at 0-unstable-2024-06-23
Date: Mon, 01 Jul 2024 21:28:22 +0000
Message-ID: <321015.rc1661559375@nixpkgs.nixlore.dev>
In-Reply-To: <321015.patch.454883d85b75@nixpkgs.nixlore.dev>
References: <321015@nixpkgs.nixlore.dev> <321015.patch.454883d85b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321015#discussion_r1661559375
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/envision.nix b/nixos/modules/programs/envision.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 9757 ];
> +      allowedUDPPorts = [ 9757 ];
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ pandapip1 ];

```suggestion
  meta.maintainers = with lib.maintainers; [ pandapip1 ];
```
It's possible to reference the `package.meta.maintainers` here and avoid having to edit many files when adding/removing maintainers of package. Maintainers of packages/modules/tests are usually equal.
