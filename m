From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Tue, 16 Jul 2024 02:45:12 +0000
Message-ID: <293135.rc1678681927@nixpkgs.nixlore.dev>
In-Reply-To: <293135.rc1510523033@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.rc1510523033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r1678681927
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -111,7 +111,9 @@ let
>      buildInputs = optionals buildUser [ zlib libuuid attr libtirpc pam ]
>        ++ optional buildUser openssl
>        ++ optional buildUser curl
> -      ++ optional (buildUser && enablePython) python3;
> +      ++ optionals (buildUser && enablePython) (with python3Packages; [
> +        python3 packaging setuptools cffi
> +      ]);

Thanks, changed!
