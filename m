From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 28 Aug 2024 09:41:11 +0000
Message-ID: <325630.rc1734346014@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.5f047b8cc62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1734346014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ] ++ optionals enablePython [ python3 ] ++ optionals enablePython pythonInputs;
> +
> +  # https://www.orfeo-toolbox.org/CookBook/CompilingOTBFromSource.html#native-build-with-system-dependencies
> +  # activates all modules and python by default
> +  cmakeFlags =
> +    [ ]
> +    ++ optionals enableFeatureExtraction [ "-DOTB_BUILD_FeaturesExtraction=ON" ]
> +    ++ optionals enableHyperspectral [ "-DOTB_BUILD_Hyperspectral=ON" ]

```suggestion
    ++ optional enableHyperspectral "-DOTB_BUILD_Hyperspectral=ON"
```
we can shorten that a bit
