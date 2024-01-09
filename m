From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: replace the FHS paths in pkg-config files
Date: Tue, 09 Jan 2024 20:21:50 +0000
Message-ID: <275921.rc1446558494@nixpkgs.nixlore.dev>
In-Reply-To: <275921.patch.5d6136a53eea@nixpkgs.nixlore.dev>
References: <275921@nixpkgs.nixlore.dev> <275921.patch.5d6136a53eea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275921#discussion_r1446558494
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -116,6 +121,22 @@ backendStdenv.mkDerivation (
> [...]
>      };
>  
> +    postPatch = ''
> +      if [[ -d pkg-config ]] ; then
> +        mkdir -p share/pkg-config
> +        mv pkg-config/* share/pkg-config/
> +        rmdir pkg-config
> +      fi

https://github.com/NixOS/nixpkgs/blob/9be143188c5f4ca69b5dc14114378f9a200931e3/pkgs/build-support/pkg-config-wrapper/setup-hook.sh#L15-L18

🤦🏻 🤦🏻 🤦🏻
