From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupen64plus: Patch src to remove unused mupen64plus-core headers, erroneously requiring libX11
Date: Tue, 22 Apr 2025 15:01:53 +0000
Message-ID: <400155.rc2054313865@nixpkgs.nixlore.dev>
In-Reply-To: <400155.rc2052681574@nixpkgs.nixlore.dev>
References: <400155@nixpkgs.nixlore.dev> <400155.rc2052681574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400155#discussion_r2054313865
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mupen64plus/package.nix b/pkgs/by-name/mu/mupen64plus/package.nix
> @@ -24,6 +25,16 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-KX4XGAzXanuOqAnRob4smO1cc1LccWllqA3rWYsh4TE=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/mupen64plus/mupen64plus-core/pull/1132
> +      url = "https://github.com/mupen64plus/mupen64plus-core/pull/1132/commits/d737386a5422f798dcb196bc58a99808a0843317.patch";

At the same time [earlier section](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches) says that patches "published elsewhere _should_ be retrieved using `fetchpatch`". I'll create a documentation issue to avoid hijacking this PR for discussion.
