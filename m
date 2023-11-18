From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llpp: 41 -> 42
Date: Sat, 18 Nov 2023 01:53:58 +0000
Message-ID: <267999.rc1398032300@nixpkgs.nixlore.dev>
In-Reply-To: <267999.patch.13d1f9aff010@nixpkgs.nixlore.dev>
References: <267999@nixpkgs.nixlore.dev> <267999.patch.13d1f9aff010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267999#discussion_r1398032300
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llpp/default.nix b/pkgs/applications/misc/llpp/default.nix
> @@ -59,7 +53,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://repo.or.cz/w/llpp.git";
>      description = "A MuPDF based PDF pager written in OCaml";
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;
>      maintainers = with maintainers; [ pSub ];
>      license = licenses.gpl3;

Not relevant to this PR really (so I'll merge anyway and this can be fixed in a follow-up), but it seems that the license here should probably be `license = [ licenses.publicdomain licenses.bsd3 ]`: https://github.com/criticic/llpp/blob/dbf07cf23e006d4bcb23469b41da50697c1907b8/LICENSE

The homepage should probably also be updated to the fork we are using

Also the `configurePhase` here seems to not be doing anything anymore either and should probably be removed?
