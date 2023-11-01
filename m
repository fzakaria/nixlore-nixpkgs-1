From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: fix build on 32-bit platforms
Date: Wed, 01 Nov 2023 21:10:56 +0000
Message-ID: <264813.rc1379337061@nixpkgs.nixlore.dev>
In-Reply-To: <264813.patch.2a3aff2620ec@nixpkgs.nixlore.dev>
References: <264813@nixpkgs.nixlore.dev> <264813.patch.2a3aff2620ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264813#discussion_r1379337061
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -251,9 +254,6 @@ buildPythonPackage rec {
>    ];
>  
>    meta = with lib; {
> -    # https://github.com/pandas-dev/pandas/issues/14866
> -    # pandas devs are no longer testing i686 so safer to assume it's broken
> -    broken = stdenv.isi686;

I think this is nice information to retain. Could you please comment out the `broken`, and rephase the comment to `pandas devs no longer test i686, it's commonly broken`
