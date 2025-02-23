From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: Fix compiling on LLVM 19
Date: Sun, 23 Feb 2025 07:57:53 +0000
Message-ID: <384435.rc1966700159@nixpkgs.nixlore.dev>
In-Reply-To: <384435.patch.23baba69f6dc@nixpkgs.nixlore.dev>
References: <384435@nixpkgs.nixlore.dev> <384435.patch.23baba69f6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384435#discussion_r1966700159
X-GitHub-Login: ShamrockLee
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

Could we use `fetchpatch2` and update the hash?
