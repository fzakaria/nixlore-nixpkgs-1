From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotool: 1.3 -> 1.5
Date: Thu, 11 Jul 2024 23:41:20 +0000
Message-ID: <326320.rc1674825078@nixpkgs.nixlore.dev>
In-Reply-To: <326320.patch.9e655bebf19d@nixpkgs.nixlore.dev>
References: <326320@nixpkgs.nixlore.dev> <326320.patch.9e655bebf19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326320#discussion_r1674825078
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/dotool/default.nix b/pkgs/tools/dotool/default.nix
> @@ -27,13 +28,15 @@ buildGoModule rec {
> [...]
>    ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
> 
>    postInstall = ''
> -    mkdir -p $out/bin
> +    mkdir -p $out/{bin,share/man/man1}
>      cp ./dotoold ./dotoolc $out/bin
> +    scdoc < doc/dotool.1.scd > dotool.1
> +    cp ./dotool.1 $out/share/man/man1/

Please use `installManPage` helper function from `installShellFiles`
