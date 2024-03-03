From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 07:26:54 +0000
Message-ID: <292888.rc1510202926@nixpkgs.nixlore.dev>
In-Reply-To: <292888.rc1510160575@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.rc1510160575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510202926
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    maintainers = with maintainers; [ eliandoran ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "ut-bin";
> +  };
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontFixup = true;

@Atemu , my idea was to split the package into three sub-derivations:

1. The old-unreal patch which is downloaded from GitHub and needs ELF patching.
2. The gog data which uses `requireFile` to obtain the data and uses `innoextract` to unpack it.
3. The final derivation which puts the patch and the data together.

The idea was also to detach the `gog` data from the rest of the derivation, since it's theoretically possible to use the original GOTY ISO instead of the GOG data (I might consider adding it provided there is interest for it).

If `runCommand` would help me achieve this, it would be great. But not sure if it applies here (or maybe I don't understand how `runCommand` works).

The only problem with this approach is that in the final derivation I copy over the data so I think I create some duplication in the nix store. The upside to this is that builds are faster, since we are not extracting the gog setup for each build (takes ~30s on my machine).

cc. @SuperSandro2000
