From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: support building with librsvg backend
Date: Sun, 17 Nov 2024 18:31:05 +0000
Message-ID: <356621.rc1845555724@nixpkgs.nixlore.dev>
In-Reply-To: <356621.rc1845311051@nixpkgs.nixlore.dev>
References: <356621@nixpkgs.nixlore.dev> <356621.rc1845311051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356621#discussion_r1845555724
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
> @@ -54,14 +55,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    mesonBuildType = "release";
>  
>    mesonFlags = [
>      "-Denable-cairo=${if enableCairo then "enabled" else "disabled"}"
>      "-Dpng-backend=${if pngSupport then "libpng" else "none"}"
> -    "-Dsvg-backend=${if svgSupport then "nanosvg" else "none"}"
> +    "-Dsvg-backend=${svgBackend}"

> We may want to look into making this backwards compatible with the previous override

That's a good idea. I reworked the commit guided by your suggestions. I wasn't able to implement them exactly as you proposed but hope I was able to capture the intent.
