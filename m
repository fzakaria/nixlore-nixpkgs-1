From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 02 Jul 2024 22:02:58 +0000
Message-ID: <324127.rc1663216048@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1663089680@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1663089680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1663216048
X-GitHub-Login: Atemu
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

We will have to find a stable mirror for these.

If push comes to shove, the internet archive could be used here as it shouldn't receive many requests for this in total (hydra.nixos.org + maybe a handful of independent builders).

Please also note that these have a different license to Immich (CC-BY-4.0) and that needs to be reflected in the drv.
