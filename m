From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcur2png: fix cross-build
Date: Fri, 20 Sep 2024 18:45:01 +0000
Message-ID: <343074.rc1769052029@nixpkgs.nixlore.dev>
In-Reply-To: <343074.rc1767801254@nixpkgs.nixlore.dev>
References: <343074@nixpkgs.nixlore.dev> <343074.rc1767801254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343074#discussion_r1769052029
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcur2png/default.nix b/pkgs/tools/graphics/xcur2png/default.nix
> @@ -11,6 +19,18 @@ stdenv.mkDerivation rec {
>      sha256 = "0858wn2p14bxpv9lvaz2bz1rk6zk0g8zgxf8iy595m8fqv4q2fya";
>    };
>  
> +  patches = [
> +    # implement malloc workaround to allow xcur2png to be cross-compiled
> +    # https://www.linuxquestions.org/questions/linux-software-2/undefined-reference-to-%60rpl_malloc%27-587256/
> +    ./malloc.diff

> Looks like the commit already exists on a separate branch [eworm-de/xcur2png@aa03546](https://github.com/eworm-de/xcur2png/commit/aa035462d950fab35d322cb87fd2f0d702251e82). Should we fetch the patch from there?

Yes
