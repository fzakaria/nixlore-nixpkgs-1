From: "bo0tzz" <bo0tzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 02 Jul 2024 20:15:53 +0000
Message-ID: <324127.rc1663115650@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1663089680@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1663089680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663115650
X-GitHub-Login: bo0tzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +  # so we have to extract it from the container
> +  geodata = runCommand "immich-geodata" {
> +    outputHash = sources.geodata_hash;
> +    outputHashMode = "recursive";
> +  } ''
> +    mkdir $out
> +    echo "Downloading immich container image"
> +    ${crane}/bin/crane export ghcr.io/immich-app/base-server-prod:${sources.container_tag} - \

The comment mentions that this is done because the geonames data is not versioned, but upstream we're not relying on any particular version of it, so I'd recommend just getting it straight from geonames instead.
