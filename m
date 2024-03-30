From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saunafs: init at 4.0.1
Date: Sat, 30 Mar 2024 19:02:40 +0000
Message-ID: <297811.rc1545480187@nixpkgs.nixlore.dev>
In-Reply-To: <297811.rc1545462114@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev> <297811.rc1545462114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811#discussion_r1545480187
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    (boost175.override { stdenv = gcc11Stdenv; })
> +    (yaml-cpp.override { stdenv = gcc11Stdenv; })

There is an assumption that saunafs was written for Ubuntu 18, which uses the old gcc. Since gcc 12 has some compatibility issues with legacy code, it is necessary to use the old gcc for saunafs.

Example gcc11<->gcc12 incompatibility - some operations are no longer considered constexpr

https://github.com/Kamillaova/yanet-flake/blob/mistress/pkgs/yanet/0003-Fix-building-on-new-compilers.patch#L11
