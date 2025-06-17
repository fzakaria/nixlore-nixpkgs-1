From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Tue, 17 Jun 2025 12:30:41 +0000
Message-ID: <402480.rc2152143729@nixpkgs.nixlore.dev>
In-Reply-To: <402480.rc2150374942@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.rc2150374942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2152143729
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2022_0.nix b/pkgs/development/libraries/tbb/2022_0.nix
> @@ -7,9 +7,9 @@
>    ninja,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2022.0.0";
> +  version = "2022.1.0";

I renamed both the file and in top-level to 2022 since renaming just the file still made it fail for all other packages that have tbb_2022_0 in them, which is exactly the problem with having the default and only one be the whole version in name.

At the same time the checks are complaining about lint(deprecation but not failure). Maybe it would be good to also move it to by-name as it recommends?
tbb 2020 -> pkgs/by-name/tb/tbb_2020/package.nix
tbb 2021 -> pkgs/by-name/tb/tbb_2021/package.nix
tbb 2022 -> pkgs/by-name/tb/tbb_2022/package.nix
