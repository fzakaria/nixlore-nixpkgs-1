From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodeinfo: init at 0.3.2
Date: Sat, 27 Apr 2024 05:06:17 +0000
Message-ID: <307090.rc1581732846@nixpkgs.nixlore.dev>
In-Reply-To: <307090.patch.f0e4ac034a63@nixpkgs.nixlore.dev>
References: <307090@nixpkgs.nixlore.dev> <307090.patch.f0e4ac034a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307090#discussion_r1581732846
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.3.2";
> +  hash = "sha256-OH0KAhocSiO6Hx78V5Ff7kKPzzRgEX4eS6/QX20VbIE=";
> +
> +  src = fetchzip {
> +    url = "https://codeberg.org/thefederationinfo/nodeinfo-go/archive/v${version}.zip";
> +    hash = "${hash}";
> +    stripRoot = true;
> +  } + "cli";

Use [`sourceRoot`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-sourceRoot) attribute to build from the repo subdir.
