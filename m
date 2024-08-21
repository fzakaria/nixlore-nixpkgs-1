From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: cleanup wrapper
Date: Wed, 21 Aug 2024 12:25:06 +0000
Message-ID: <332274.rc1724961732@nixpkgs.nixlore.dev>
In-Reply-To: <332274.patch.a2114a30edbb@nixpkgs.nixlore.dev>
References: <332274@nixpkgs.nixlore.dev> <332274.patch.a2114a30edbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332274#discussion_r1724961732
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -4,25 +4,13 @@
> [...]
> -    fd
> -    ripgrep
> -    fzf
> -    zoxide
> -    imagemagick
> -    chafa
> -  ],
> +  runtimeDeps ? (ps: ps),

Why is this a function, and how is this making it easier to override?
If I want to remove the optional deps, I'd have to write `yazi.override { runtimeDeps = _: []; }`? That just seems confusing/unintuitive.
