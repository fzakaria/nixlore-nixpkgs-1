From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 08 Jan 2024 08:17:01 +0000
Message-ID: <278050.rc1444272914@nixpkgs.nixlore.dev>
In-Reply-To: <278050.rc1444206348@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev> <278050.rc1444206348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#discussion_r1444272914
X-GitHub-Login: purcell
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

For comparison, Jellyfin bundles an ffmpeg binary but we still include the one from nixpkgs. Agree re. path vs. LD_LIBRARY_PATH, so I've moved that item to `--prefix PATH`.
