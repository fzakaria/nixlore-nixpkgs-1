From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xbill: fix build
Date: Thu, 03 Jul 2025 15:17:19 +0000
Message-ID: <422103.rc2183059967@nixpkgs.nixlore.dev>
In-Reply-To: <422103.patch.dbcd3fcef426@nixpkgs.nixlore.dev>
References: <422103@nixpkgs.nixlore.dev> <422103.patch.dbcd3fcef426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422103#discussion_r2183059967
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbill/package.nix b/pkgs/by-name/xb/xbill/package.nix
> @@ -53,11 +66,14 @@ stdenv.mkDerivation rec {
>      install -Dm644 pixmaps/icon.xpm $out/share/pixmaps/xbill.xpm
>    '';
>  
> -  meta = with stdenv; {
> +  meta = {

This is missing `platforms` as well. Looks like it should be `lib.platforms.unix`.
