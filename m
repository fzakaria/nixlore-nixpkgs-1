From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vix: limit package to x86_64-linux
Date: Mon, 04 Nov 2024 03:43:37 +0000
Message-ID: <353569.rc1827158963@nixpkgs.nixlore.dev>
In-Reply-To: <353569.rc1827158190@nixpkgs.nixlore.dev>
References: <353569@nixpkgs.nixlore.dev> <353569.rc1827158190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353569#discussion_r1827158963
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vix/default.nix b/pkgs/tools/misc/vix/default.nix
> @@ -13,6 +13,10 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> +  configureFlags = [
> +    (lib.enableFeature (!stdenv.isDarwin) "sdltest")

Oops, yeah. Old silly shorthand.
