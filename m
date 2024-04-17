From: "WhenFreedom" <WhenFreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adding swhkd to nixpkgs and added WhenFreedom to maintainers.
Date: Wed, 17 Apr 2024 12:59:26 +0000
Message-ID: <299648.rc1568805145@nixpkgs.nixlore.dev>
In-Reply-To: <299648.rc1544960924@nixpkgs.nixlore.dev>
References: <299648@nixpkgs.nixlore.dev> <299648.rc1544960924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299648#discussion_r1568805145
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

Hello, sorry it's taking so long. I could not figure out how to do what you suggested. 

However, I did in fact realize that this version of swhkd is considerably old. This package build currently points to a relatively old version released in 2022. 

I would just help PR a release into swhkd, but there is currently a problem with the most recent version of the actual program which is not desirable at all. Currently as it stands, when the program is activated with pkexec, it absolutely kills the WiFi until the network manager is restarted. This is something to do with rfkill. 

I'm just waiting for this to be resolved so there will be an all clear for there to be a new release.
