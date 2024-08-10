From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Sat, 10 Aug 2024 08:38:51 +0000
Message-ID: <333099.rc1712606234@nixpkgs.nixlore.dev>
In-Reply-To: <333099.rc1708291427@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev> <333099.rc1708291427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#discussion_r1712606234
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    repo = "ypbind-mt";
> +    rev = "v${version}";
> +    hash = "sha256-P8LH1vBTrNdgUQhzeixxBZR4atXyRVF+DuUbR6UeBJY=";
> +  };
> +
> +  outputs = [ "out" ];
> +
> +  configurePhase = ''

Without the `configurePhase/installPhase` settings the derivation tried to install the files to the global root `/` directory.
 Has been fixed in my refactor commit [`97c8bec` (#333099)](https://github.com/NixOS/nixpkgs/pull/333099/commits/97c8bec445635a1a843d91f7d1eac67e274f9565)
