From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: deprecate `libelf` package in favor of `elfutils`
Date: Sat, 02 Dec 2023 01:58:49 +0000
Message-ID: <271568.rc1412700323@nixpkgs.nixlore.dev>
In-Reply-To: <271568.patch.3bb7122e31cb@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev> <271568.patch.3bb7122e31cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568#discussion_r1412700323
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nvc/default.nix b/pkgs/applications/science/electronics/nvc/default.nix
> @@ -52,9 +48,9 @@ stdenv.mkDerivation rec {
>    configureScript = "../configure";
>  
>    configureFlags = [
> -    "--enable-vhpi"
>      "--disable-lto"
>    ];
> +  dontDisableStatic = true;

I added this to silence a build warning.
