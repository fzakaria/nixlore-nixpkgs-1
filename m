From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Sun, 02 Mar 2025 13:05:43 +0000
Message-ID: <383071.rc1976623336@nixpkgs.nixlore.dev>
In-Reply-To: <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1976623336
X-GitHub-Login: GaetanLepage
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

Why are you explicitly disabling install checks?
