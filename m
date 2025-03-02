From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Sun, 02 Mar 2025 13:23:01 +0000
Message-ID: <383071.rc1976627227@nixpkgs.nixlore.dev>
In-Reply-To: <383071.rc1976623336@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.rc1976623336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1976627227
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -60,38 +216,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      tinyxml
> +    ]
> +    ++ otb-itk.propagatedBuildInputs
> +    ++ optionals enablePython ([ python3 ] ++ pythonInputs)
> +    ++ optionals enableShark [ otb-shark ];
>  
> -  pythonPath = optionals enablePython pythonInputs;
> +  doInstallCheck = false;

Thanks @GaetanLepage !

I cannot recall correctly, but I think initially I had some issues with them and it took forever on my laptop to build so I had disabled them completely. However there are around [2100 tests](https://www.orfeo-toolbox.org/CookBook/CompilingOTBFromSource.html#tests) as mentioned it might take as long as 3hr so while testing locally I don't think it's worth that time.
