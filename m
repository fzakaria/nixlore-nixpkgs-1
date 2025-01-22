From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineflash: init at 0.5.5
Date: Wed, 22 Jan 2025 19:29:23 +0000
Message-ID: <369458.rc1925857211@nixpkgs.nixlore.dev>
In-Reply-To: <369458.rc1925703558@nixpkgs.nixlore.dev>
References: <369458@nixpkgs.nixlore.dev> <369458.rc1925703558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369458#discussion_r1925857211
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha256-4tcwEok36vuXbtlZNUkLNw1kHFQPBEJM/gWRhRWNLPg=";
> +  };
> +
> +  cargoHash = "sha256-l01It6mUflENlADW6PpOQvK1o4qOjbTsMLB6n+OIl0U=";
> +
> +  patches = [
> +    ./fix_pkexec_path.patch
> +  ];

Perhaps it’s just a personal preference, but I perceive the patches as more durable / likely to fail loudly if they no longer apply as intended. I couldn’t (practically) use a patch for the executable paths, since it needed string interpolation.
Of course, it would be easy to use `substituteInPlace` for this as well, if consistency is preferred.
