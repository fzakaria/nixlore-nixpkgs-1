From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 04:01:43 +0000
Message-ID: <317861.rc1630619379@nixpkgs.nixlore.dev>
In-Reply-To: <317861.rc1630611199@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.rc1630611199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1630619379
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +      --replace "/usr/bin/env" "${lib.getExe' coreutils "env"}"
> +  '';
> +
> +  postBuild = ''
> +    mkdir -p codedir
> +
> +    for file in ../doc/langref/*.zig; do
> +      stage3/bin/zig run ../tools/doctest.zig -- --zig $PWD/stage3/bin/zig -i "$file" -o codedir/$(basename "$file").out

It seems `-o` might be the problem.
