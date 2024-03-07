From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Thu, 07 Mar 2024 07:54:11 +0000
Message-ID: <292993.rc1515696440@nixpkgs.nixlore.dev>
In-Reply-To: <292993.r1921685425@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev> <292993.r1921685425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#discussion_r1515696440
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/autotools.nix b/pkgs/servers/sql/postgresql/autotools.nix
> @@ -0,0 +1,163 @@
> [...]
> +    url = "mirror://postgresql/source/v${version}/postgresql-${version}.tar.bz2";
> +    inherit hash;
> +  };
> +
> +  hardeningEnable = lib.optionals (!stdenv.cc.isClang) [ "pie" ];
> +
> +  outputs = [ "out" "lib" "doc" "man" ];
> +  setOutputFlags = false; # $out retains configureFlags :-/

After working a bit more on follow-up branches, I think the definition of outputs should be moved into `generic.nix`, too. We should make sure to always have the same split in both builds.
