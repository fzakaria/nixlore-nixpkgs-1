From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: Fix compiling on LLVM 19
Date: Sun, 23 Feb 2025 11:07:09 +0000
Message-ID: <384435.rc1966743294@nixpkgs.nixlore.dev>
In-Reply-To: <384435.rc1966700159@nixpkgs.nixlore.dev>
References: <384435@nixpkgs.nixlore.dev> <384435.rc1966700159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384435#discussion_r1966743294
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
> @@ -28,6 +29,20 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-ZmHj1BSyoMBCuxI5hrRiBEb5pDUsGzis+T5FSX27UN8=";
>    };
>  
> +  patches = [
> +    # Fix compilation on LLVM 19 - https://github.com/ukoethe/vigra/pull/592
> +    (fetchpatch {

> Could we use `fetchpatch2` and update the hash?

why? fetchpatch2 is kind of broken given it is unstable and the hash can change unless `?full_index=1` is appended to the url for GitHub. tho given the patch is not merged should be vendored anyway.
