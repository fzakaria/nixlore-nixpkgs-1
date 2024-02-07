From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: 2.5.0 -> 3.0.0
Date: Wed, 07 Feb 2024 07:42:13 +0000
Message-ID: <286057.rc1481013194@nixpkgs.nixlore.dev>
In-Reply-To: <286057.patch.7920b15ab455@nixpkgs.nixlore.dev>
References: <286057@nixpkgs.nixlore.dev> <286057.patch.7920b15ab455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286057#discussion_r1481013194
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/precice/default.nix b/pkgs/development/libraries/precice/default.nix
> @@ -1,16 +1,20 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-n/UuiVHw1zwlhwR/HDaKgoMnPy6fm9HWZ5FmAr7F/GE=";
> +    hash = "sha256-RuZ18BFdusMHC+Yuapc2N8cEetLu32e28J34HH+gHOg=";
>    };
>  
> +  patches = [
> +    ./cmake_fix.patch # can be removed with the next release https://github.com/precice/precice/releases/tag/v3.0.0

Can we do `fetchpatch` instead so we don't have to carry that patchfile in-tree?
