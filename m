From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: 202402 -> 202405
Date: Sun, 07 Jul 2024 13:56:22 +0000
Message-ID: <321143.rc1667700029@nixpkgs.nixlore.dev>
In-Reply-To: <321143.patch.24efbe2c36e5@nixpkgs.nixlore.dev>
References: <321143@nixpkgs.nixlore.dev> <321143.patch.24efbe2c36e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321143#discussion_r1667700029
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -48,29 +46,27 @@ edk2 = stdenv.mkDerivation rec {
> [...]
> -  srcWithVendoring = fetchFromGitHub {
> +  src = fetchFromGitHub {
>      owner = "tianocore";
>      repo = "edk2";
>      rev = "edk2-stable${edk2.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-Nurm6QNKCyV6wvbj0ELdYAL7mbZ0yg/tTwnEJ+N18ng=";
> +    hash = "sha256-7vNodHocwqQiO0ZXtqo8lEOFyt8JkFHcAathEhrKWE0=";

Please verify if hash here should be:
`sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=`

(This fixes build for me.)

To speed things up, I have proposed a PR at:
https://github.com/NixOS/nixpkgs/pull/325267

Please review it, and particularly verify on why the hash has/wasn't changed.
