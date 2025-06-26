From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-calc: 2.3.1 -> 2.3.2
Date: Thu, 26 Jun 2025 06:48:37 +0000
Message-ID: <416452.rc2168296083@nixpkgs.nixlore.dev>
In-Reply-To: <416452.patch.9e3145ac37be@nixpkgs.nixlore.dev>
References: <416452@nixpkgs.nixlore.dev> <416452.patch.9e3145ac37be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416452#discussion_r2168296083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-calc/package.nix b/pkgs/by-name/ro/rofi-calc/package.nix
> @@ -37,12 +39,16 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  mesonBuildType = "release";
>  
>    postPatch = ''
> -    sed "s|qalc_binary = \"qalc\"|qalc_binary = \"${libqalculate}/bin/qalc\"|" -i src/calc.c
> +    substituteInPlace src/calc.c --replace-fail \
> +      "qalc_binary = \"qalc\"" \
> +      "qalc_binary = \"${libqalculate}/bin/qalc\""

```suggestion
      "qalc_binary = \"${lib.getExe libqalculate}\""
```
