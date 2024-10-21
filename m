From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build
Date: Mon, 21 Oct 2024 12:29:27 +0000
Message-ID: <350201.rc1808702786@nixpkgs.nixlore.dev>
In-Reply-To: <350201.rc1808587712@nixpkgs.nixlore.dev>
References: <350201@nixpkgs.nixlore.dev> <350201.rc1808587712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350201#discussion_r1808702786
X-GitHub-Login: Bot-wxt1221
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

Oops.
