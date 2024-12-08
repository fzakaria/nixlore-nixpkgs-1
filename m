From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.oddsprout: fix test on darwin
Date: Sun, 08 Dec 2024 04:12:32 +0000
Message-ID: <358547.rc1874609857@nixpkgs.nixlore.dev>
In-Reply-To: <358547.patch.020446415171@nixpkgs.nixlore.dev>
References: <358547@nixpkgs.nixlore.dev> <358547.patch.020446415171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358547#discussion_r1874609857
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
> @@ -30,6 +31,15 @@ buildPythonPackage rec {
>      ixia
>    ];
>  
> +  patches = [
> +    # https://github.com/trag1c/oddsprout/pull/8
> +    (fetchpatch2 {
> +      name = "allow-periods-in-path.patch";
> +      url = "https://github.com/trag1c/oddsprout/commit/09572ba2c2f045f2357c41b20646ce0420364758.patch";

This should be in-tree commit https://github.com/trag1c/oddsprout/commit/59713a797e7748d48f59f92397981c93a81f2c28.patch
