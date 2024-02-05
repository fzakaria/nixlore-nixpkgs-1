From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 05 Feb 2024 15:02:42 +0000
Message-ID: <278050.rc1478394464@nixpkgs.nixlore.dev>
In-Reply-To: <278050.rc1444206348@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev> <278050.rc1444206348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#discussion_r1478394464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
> @@ -1,25 +1,42 @@
> [...]
> +    mkdir -p $out/{bin,share/${pname}-${version}}
> +    cp -r * $out/share/${pname}-${version}/.
> +
> +    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/NzbDrone \
> +      --add-flags "$out/share/${pname}-${version}/Sonarr.dll" \
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> -          curl sqlite libmediainfo ]}
> +          curl sqlite openssl ffmpeg icu ]}

Lets move this into a seperate PR as this could cause unforeseen regressions.
