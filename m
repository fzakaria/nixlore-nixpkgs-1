From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: Use vendored statically linked libck
Date: Tue, 14 May 2024 12:46:46 +0000
Message-ID: <309564.rc1599969516@nixpkgs.nixlore.dev>
In-Reply-To: <309564.rc1591514376@nixpkgs.nixlore.dev>
References: <309564@nixpkgs.nixlore.dev> <309564.rc1591514376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309564#discussion_r1599969516
X-GitHub-Login: Mic92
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

Mhm. Actually this doesn't work for cross compiling. I just hard-coded the list for now. It's not very likely that we will get a lot of compilers here as it requires a quite significant amount of engineering to maintain.
