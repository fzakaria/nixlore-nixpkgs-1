From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Mon, 21 Oct 2024 11:17:49 +0000
Message-ID: <350201.rc1808587712@nixpkgs.nixlore.dev>
In-Reply-To: <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev> <350201.patch.d9054c25ce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#discussion_r1808587712
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -26,17 +25,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      else
> +        [ ]
> +    );
> +
> +  cmakeFlags = [
> +    "
> +      -DCUSTOM_COMPILE_OPTIONS=-Wno-error=sign-compare
> +      "

Why not as a single line?
