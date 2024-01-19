From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1848->1892
Date: Fri, 19 Jan 2024 13:41:25 +0000
Message-ID: <281812.rc1459025551@nixpkgs.nixlore.dev>
In-Reply-To: <281812.rc1458200486@nixpkgs.nixlore.dev>
References: <281812@nixpkgs.nixlore.dev> <281812.rc1458200486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281812#discussion_r1459025551
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -29,21 +32,24 @@ let
> [...]
>      substituteInPlace ./ggml-metal.m \
>        --replace '[bundle pathForResource:@"ggml-metal" ofType:@"metal"];' "@\"$out/bin/ggml-metal.metal\";"
>    '';
>  
> -  nativeBuildInputs = [ cmake ] ++ lib.optionals blasSupport [ pkg-config ] ++ lib.optionals cudaSupport [
> +  nativeBuildInputs = [
> +    cmake
> +    git # not used for anything just included to silence a warning

ah just checked and there are 2 other git warnings. I tend to agree with you, this doesn't really improve anything.
