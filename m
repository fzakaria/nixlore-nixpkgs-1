From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: fix build
Date: Fri, 18 Oct 2024 12:01:26 +0000
Message-ID: <349516.rc1806381093@nixpkgs.nixlore.dev>
In-Reply-To: <349516.rc1806350847@nixpkgs.nixlore.dev>
References: <349516@nixpkgs.nixlore.dev> <349516.rc1806350847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349516#discussion_r1806381093
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -86,7 +87,13 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  patches = [ ./shutup-erofs-errors.patch ];
> +  patches = [
> +    ./shutup-erofs-errors.patch
> +    (fetchpatch {
> +      url = "https://github.com/renpy/renpy/pull/5687.patch?full_index=1";

Done.
