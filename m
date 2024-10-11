From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: refactor top-level to deprecate default ABI version
Date: Fri, 11 Oct 2024 07:01:40 +0000
Message-ID: <345611.rc1796511141@nixpkgs.nixlore.dev>
In-Reply-To: <345611@nixpkgs.nixlore.dev>
References: <345611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345611#discussion_r1796511141
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit2-sharp/default.nix b/pkgs/development/libraries/webkit2-sharp/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>    installFlags = ["GAPIXMLDIR=/tmp/gapixml"];
>  
>    passthru = {
> -    inherit webkitgtk;
> +    inherit webkitgtk_4_0;

This should probably remain so that the user can get the correct ABI version used by this library. Otherwise, they could just use the top-level one.
