From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black-hole-solver: migrate to by-name, fix cross
Date: Sat, 19 Apr 2025 05:31:47 +0000
Message-ID: <397056.rc2051397676@nixpkgs.nixlore.dev>
In-Reply-To: <397056.rc2040630763@nixpkgs.nixlore.dev>
References: <397056@nixpkgs.nixlore.dev> <397056.rc2040630763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397056#discussion_r2051397676
X-GitHub-Login: uninsane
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

just tested the suggested change: `perl.withPackages ...` produces a perl for the host platform, even if the result is in `depsBuildBuild`, `nativeBuildInputs`, etc.
