From: "WhenFreedom" <WhenFreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Thu, 04 Apr 2024 17:00:20 +0000
Message-ID: <299648.rc1552088378@nixpkgs.nixlore.dev>
In-Reply-To: <299648.rc1544960924@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.rc1544960924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1552088378
X-GitHub-Login: WhenFreedom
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

> what's this for? the upstream repository already has a lockfile, and we shouldn't modify that, otherwise our builds may not be reproducible.

Hello, excuse me for the late response. I had been away over Easter. 
The reason these lines are there is because I had been getting these error codes:
```
> error: the lock file /build/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
> If you want to try to generate the lock file without accessing the network, remove the --frozen flag and use --offline instead.
```
Generating a new lockfile helped the build pass.
