From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:09:10 +0000
Message-ID: <315176.rc1616643898@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.2bf350788ce6@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.2bf350788ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616643898
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix b/pkgs/os-specific/bsd/freebsd/pkgs/bin.nix
> @@ -0,0 +1,92 @@
> [...]
> +  lorder,
> +  mandoc,
> +  groff,
> +  byacc,
> +  gencat,
> +}:
> +mkDerivation {
> +  pname = "bins";

Why do we need a single derivation with every binary that FreeBSD has?  It seems weird that we need both sh and csh, for example, when every build environment will already have bash.  Also that groff and mandoc are included, when anywhere else they'd be separately specified inputs.
