From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update kcl to version 0.9.3
Date: Fri, 26 Jul 2024 08:31:31 +0000
Message-ID: <327390.rc1692703407@nixpkgs.nixlore.dev>
In-Reply-To: <327390.rc1692696486@nixpkgs.nixlore.dev>
References: <327390@nixpkgs.nixlore.dev> <327390.rc1692696486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327390#discussion_r1692703407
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

builds fine on x64 darwin removing the cctools from inputs

https://github.com/NixOS/nixpkgs/pull/330118
