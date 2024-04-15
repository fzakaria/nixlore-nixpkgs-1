From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Mon, 15 Apr 2024 15:26:11 +0000
Message-ID: <303969.rc1565980594@nixpkgs.nixlore.dev>
In-Reply-To: <303969.rc1564942475@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev> <303969.rc1564942475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#discussion_r1565980594
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -32,11 +32,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "openttd";
> -  version = "13.4";
> +  version = "14.0";
>  
> -  src = fetchurl {
> +  src = fetchzip {

> Why is downloading from Github better than the CDN link advertised on the official webpage?

Fetching the source directly from GitHub is more safe and preferred over fetching from a tarball provided by the distributor.

Fyi, I did not even ask the user to use `fetchzip` and of course there's a [difference](https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchurl) between `fetchzip` and `fetchurl`.
