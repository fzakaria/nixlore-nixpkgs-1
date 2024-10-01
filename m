From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Tue, 01 Oct 2024 20:21:52 +0000
Message-ID: <345754.rc1783486050@nixpkgs.nixlore.dev>
In-Reply-To: <345754.rc1783457118@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.rc1783457118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1783486050
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -121,7 +121,7 @@ let
>    };
>  in
>  buildFHSEnv {
> -  name = "${pname}-${version}";
> +  name = "${pname}";

Using `inherit meta` now, but I've kept the `name = pname` for the moment while I investigate an evaluation error.

Getting the error with "You must provide name if pname or version (preferred) is missing." when using `inherit meta pname;` at the very end (and no `name = pname;` at the top)
