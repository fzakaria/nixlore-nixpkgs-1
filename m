From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black-hole-solver: migrate to by-name, fix cross
Date: Sat, 12 Apr 2025 15:39:56 +0000
Message-ID: <397056.rc2040680061@nixpkgs.nixlore.dev>
In-Reply-To: <397056.rc2040630763@nixpkgs.nixlore.dev>
References: <397056@nixpkgs.nixlore.dev> <397056.rc2040630763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397056#discussion_r2040680061
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/black-hole-solver/package.nix b/pkgs/by-name/bl/black-hole-solver/package.nix
> @@ -21,24 +20,23 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cmake
> -    perl
> +    (buildPackages.perl.withPackages (ps: [ ps.PathTiny ]))

I think using `withPackages` breaks splicing, but I will check again.
