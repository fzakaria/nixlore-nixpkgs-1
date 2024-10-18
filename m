From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.cc-wrapper: Run with an empty path
Date: Fri, 18 Oct 2024 20:31:09 +0000
Message-ID: <349585.rc1806989578@nixpkgs.nixlore.dev>
In-Reply-To: <349585.patch.8de11b252d4a@nixpkgs.nixlore.dev>
References: <349585@nixpkgs.nixlore.dev> <349585.patch.8de11b252d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349585#discussion_r1806989578
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -20,58 +25,60 @@ in stdenv.mkDerivation {
> [...]
> +    unset PATH
> +
> +    NIX_DEBUG=1 ${CC} -v
> +    NIX_DEBUG=1 ${CXX} -v
>  
>      echo "checking whether compiler builds valid C binaries... " >&2
> -    $CC -o cc-check ${./cc-main.c}
> +    ${CC} -o cc-check ${./cc-main.c}

Why not `PATH= ${CC} ...`
