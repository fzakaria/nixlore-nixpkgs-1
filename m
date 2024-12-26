From: "DrakeTDL" <DrakeTDL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Thu, 26 Dec 2024 19:24:14 +0000
Message-ID: <323231.rc1898074533@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc1897787393@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc1897787393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1898074533
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,50 +1,138 @@
> [...]
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
>    };
> -})
> +}).overrideAttrs

> any particular reason for this overrideAttrs? can put `passthru` in buildGoModule itself.

I initially did that because buildGoModule didn't accept a fixed-point function and I didn't think that I could request itself from the arguments. Don't know why I thought that since it is a package like any other.

As suggested, I inlined `passthru` and inherited frontend.
