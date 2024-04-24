From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystfel: 0.10.2 -> 0.11.0
Date: Wed, 24 Apr 2024 21:27:30 +0000
Message-ID: <305305.rc1578539685@nixpkgs.nixlore.dev>
In-Reply-To: <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
References: <305305@nixpkgs.nixlore.dev> <305305.patch.693a4f85a33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305305#discussion_r1578539685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -216,9 +230,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  mesonBuildType = "debugoptimized";
> +  dontStrip = true;
> +
>    postInstall = lib.optionalString withBitshuffle ''
>      for file in $out/bin/*; do
> -      wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins
> +      wrapProgram $file --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins --prefix PATH ":" ${lib.makeBinPath [ millepede-ii ]}

```suggestion
      wrapProgram $file \
        --set HDF5_PLUGIN_PATH ${hdf5-external-filter-plugins}/lib/plugins \
        --prefix PATH ":" ${lib.makeBinPath [ millepede-ii ]}
```
