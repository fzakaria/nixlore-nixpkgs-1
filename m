From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: Use vendored statically linked libck
Date: Mon, 06 May 2024 20:22:13 +0000
Message-ID: <309564.rc1591514376@nixpkgs.nixlore.dev>
In-Reply-To: <309564.patch.2df7707d2b0d@nixpkgs.nixlore.dev>
References: <309564@nixpkgs.nixlore.dev> <309564.patch.2df7707d2b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309564#discussion_r1591514376
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -33,11 +32,28 @@ stdenv.mkDerivation rec {
> [...]
> +  # Vendored libck version require more hacks than regular nixpkgs' one.
> +  # Sysbench related on statically linked vendored libck.
> +  postPatch = ''
> +    substituteInPlace \
> +      third_party/concurrency_kit/ck/configure \
> +        --replace \
> +          'COMPILER=`./.1 2> /dev/null`' \
> +          "COMPILER=gcc" \

I'm maybe missing something here; is there a reason `COMPILER` is being set to `gcc` instead of something like `${stdenv.cc.cc.pname}`?

EDIT: Seems like [the program that's run](https://github.com/akopytov/sysbench/blob/ba9b4553796d375f07088629e8e33976db53bbc0/third_party/concurrency_kit/ck/configure#L581-L607) (`.1`) will return `clang`, `mingw64`, etc. though only `mingw64` (and `suncc` but I don't think that's relevant for us?) has special handling.
