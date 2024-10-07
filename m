From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: adoption by the geospatial team
Date: Mon, 07 Oct 2024 08:49:48 +0000
Message-ID: <344941.rc1789796763@nixpkgs.nixlore.dev>
In-Reply-To: <344941.patch.3def589d716c@nixpkgs.nixlore.dev>
References: <344941@nixpkgs.nixlore.dev> <344941.patch.3def589d716c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344941#discussion_r1789796763
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/gmt/default.nix b/pkgs/applications/gis/gmt/default.nix
> @@ -106,7 +106,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      '';
>      platforms = lib.platforms.unix;
>      license = lib.licenses.lgpl3Plus;
> -    maintainers = with lib.maintainers; [ tviti ];
> +    maintainers = with lib.maintainers; teams.geospatial.members ++ [ tviti ];

```suggestion
    maintainers = with lib.maintainers; lib.teams.geospatial.members ++ [ tviti ];
```

otherwise it doesn't evaluate

```
nix eval --json  .#gmt.meta.maintainers
error: undefined variable 'teams'

       at /nix/store/6pyc572h1q17qad930nabkfn9sbj318y-source/pkgs/applications/gis/gmt/default.nix:109:41:

          108|     license = lib.licenses.lgpl3Plus;
          109|     maintainers = with lib.maintainers; teams.geospatial.members ++ [ tviti ];
             |                                         ^
          110|   };
```
