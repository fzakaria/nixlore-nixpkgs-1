From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update kcl to version 0.9.3
Date: Fri, 26 Jul 2024 08:25:54 +0000
Message-ID: <327390.rc1692696486@nixpkgs.nixlore.dev>
In-Reply-To: <327390.patch.cab3d18c1782@nixpkgs.nixlore.dev>
References: <327390@nixpkgs.nixlore.dev> <327390.patch.cab3d18c1782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327390#discussion_r1692696486
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -1,44 +1,59 @@
> [...]
>      "-w -s"
>      "-X=kcl-lang.io/cli/pkg/version.version=v${version}"
>    ];
>  
> -  nativeBuildInputs = [ makeWrapper installShellFiles ];
> -  buildInputs = [ kclvm kclvm_cli ];
> +  nativeBuildInputs = [ makeWrapper installShellFiles ] ++ (
> +    lib.optionals stdenv.isDarwin [ darwin.cctools ]

`darwin.cctools` moved to `pkgs/by-name/cctools` in staging and staging-next so this is created eval errors.
https://gist.github.com/GrahamcOfBorg/cc66a857ef768344f881acbbaacc32bf  however, isn't cctools already part of the stdenv? Perhaps i'm missing something but it seems like all of the `darwin.cctools` can just be removed and not effect the build.
