From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 11:33:06 +0000
Message-ID: <419487.rc2166493566@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2163319616@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2163319616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2166493566
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/timekpr/package.nix b/pkgs/by-name/ti/timekpr/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.launchpad.net/timekpr-next";
> +    tag = "v0.5.8";
> +    hash = "sha256-Y0jAKl553HjoP59wJnKBKq4Ogko1cs8uazW2dy7AlBo=";
> +  };
> +
> +  # Generate setup.py because the upstream repository does not include it

> The upstream does not use any Python build system.

Interesting. That's very odd, but thanks for writing one then.

I wonder if we should open an issue upstream asking them to include a python setup script? Or commit whatever build system they've been using locally?

EDIT: looking closer, I suspect they do everything with the debian install spec that you derive your `preInstall` from.
