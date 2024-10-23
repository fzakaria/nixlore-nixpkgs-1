From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Wed, 23 Oct 2024 10:36:09 +0000
Message-ID: <331750.rc1812458083@nixpkgs.nixlore.dev>
In-Reply-To: <331750.rc1811558569@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.rc1811558569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1812458083
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_0/package.nix b/pkgs/by-name/ne/netbox_4_0/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-0yEz7v5RL1+cqbGDyuyEsywFonJQfPdVIQdL0qLyc04=";
> +  };
> +
> +  patches = [
> +    ./custom-static-root.patch
> +    # From https://github.com/netbox-community/netbox/pull/17620

Why would it be better to `fetchpatch` ? One could argue it is safer and wouldn't change even if upstream does introduce new changes or gets compromised.
