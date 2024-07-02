From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 02 Jul 2024 20:17:50 +0000
Message-ID: <324127.rc1663119029@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1663089680@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1663089680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663119029
X-GitHub-Login: jvanbruegge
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

The comment means that the geonames is not versioned in any way. Downloading it today is different from downloading it tomorrow
