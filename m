From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Fri, 29 Mar 2024 23:52:57 +0000
Message-ID: <299648.rc1544960924@nixpkgs.nixlore.dev>
In-Reply-To: <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.patch.36d5149b8bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1544960924
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +      pkg-config
> +    ];
> +
> +    cargoHash = "sha256-NAVqwYJA0+X0dFC3PBaW+QJxvJtSgl4Y/VNfNO3jnLA=";
> +
> +    preBuild = ''
> +      cargo generate-lockfile
> +    '';

what's this for? the upstream repository already has a lockfile, and we shouldn't modify that, otherwise our builds may not be reproducible.
