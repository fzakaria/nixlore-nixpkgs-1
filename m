From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: avoid using system curl on darwin
Date: Fri, 06 Dec 2024 01:25:28 +0000
Message-ID: <300521.rc1872439655@nixpkgs.nixlore.dev>
In-Reply-To: <300521.rc1870706638@nixpkgs.nixlore.dev>
References: <300521@nixpkgs.nixlore.dev> <300521.rc1870706638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300521#discussion_r1872439655
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -92,7 +92,10 @@ rec {
>        patchShebangs ./install.sh
>        ./install.sh --prefix=$out \
>          --components=cargo
> -
> +    '' + lib.optionalString stdenv.isDarwin ''

Thanks! I updated the commit and changed the target to the staging branch.
