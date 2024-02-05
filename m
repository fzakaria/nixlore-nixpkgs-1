From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 05 Feb 2024 14:24:04 +0000
Message-ID: <278050.rc1478336420@nixpkgs.nixlore.dev>
In-Reply-To: <278050.patch.40a57ba84bdd@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev> <278050.patch.40a57ba84bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#discussion_r1478336420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
> @@ -1,25 +1,43 @@
> [...]
> -    cp -r * $out/bin/
> -    makeWrapper "${mono}/bin/mono" $out/bin/NzbDrone \
> -      --add-flags "$out/bin/Sonarr.exe" \
> +    mkdir -p $out/{bin,share/${pname}-${version}}
> +    cp -r * $out/share/${pname}-${version}/.
> +
> +    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/NzbDrone \
> +      --add-flags "$out/share/${pname}-${version}/Sonarr.dll" \

```suggestion
      --add-flags "$out/share/sonarr-${version}/Sonarr.dll" \
```
