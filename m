From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vboot_reference: 135.16209 -> 143.16463; refactor; build with flashrom; rename to vboot-utils
Date: Tue, 05 Aug 2025 12:00:46 +0000
Message-ID: <418036.rc2254133475@nixpkgs.nixlore.dev>
In-Reply-To: <418036.patch.e3115a58eefa@nixpkgs.nixlore.dev>
References: <418036@nixpkgs.nixlore.dev> <418036.patch.e3115a58eefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418036#discussion_r2254133475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
> @@ -3,36 +3,62 @@
> [...]
> +      rev = finalAttrs.rev + "-master";
> +      hash = "sha256-7ZpxGe8VqfyyOovuLlET6na0f1ejE9pxC+dHuYdwFww=";
> +    };
> +
> +    # require git
> +    mesonFlags = _prev.mesonFlags ++ [ (lib.mesonEnable "documentation" false) ];
> +
> +    # require specific hardware

```suggestion
    # requires git
    mesonFlags = _prev.mesonFlags ++ [ (lib.mesonEnable "documentation" false) ];

    # requires specific hardware
```
