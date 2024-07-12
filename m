From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotool: 1.3 -> 1.5
Date: Fri, 12 Jul 2024 06:12:21 +0000
Message-ID: <326320.rc1675367182@nixpkgs.nixlore.dev>
In-Reply-To: <326320.rc1674825078@nixpkgs.nixlore.dev>
References: <326320@nixpkgs.nixlore.dev> <326320.rc1674825078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326320#discussion_r1675367182
X-GitHub-Login: idlip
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

Thank you, updated it!
