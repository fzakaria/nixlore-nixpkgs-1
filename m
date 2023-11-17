From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geoserver: fix startup script and add nixos test
Date: Fri, 17 Nov 2023 23:16:20 +0000
Message-ID: <268187.rc1397981617@nixpkgs.nixlore.dev>
In-Reply-To: <268187.patch.a08880000dee@nixpkgs.nixlore.dev>
References: <268187@nixpkgs.nixlore.dev> <268187.patch.a08880000dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268187#discussion_r1397981617
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/geoserver/default.nix b/pkgs/servers/geospatial/geoserver/default.nix
> @@ -27,12 +40,16 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      description = "Open source server for sharing geospatial data";
>      homepage = "https://geoserver.org/";
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ sikmir ];
> +    maintainers = with maintainers; teams.geospatial.members;

```suggestion
    maintainers = teams.geospatial.members;
```
