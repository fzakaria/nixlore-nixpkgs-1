From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Mon, 06 Nov 2023 00:16:04 +0000
Message-ID: <265694.rc1382681095@nixpkgs.nixlore.dev>
In-Reply-To: <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1382681095
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    qtwebsockets
> +  ]);
> +
> +  cmakeFlags = [
> +    "-DReadline_INCLUDE_DIR=${readline.dev}/include/readline"
> +    "-DReadline_LIBRARY=${readline}/lib/libreadline.so"
> +    "-DReadline_ROOT_DIR=${readline.dev}"
> +    "-DTOR_DIR=${tor}/bin"

Maybe, for consistency.
```suggestion
    "-DTOR_DIR=${lib.getBin tor}/bin"
```
or
```suggestion
    "-DTOR_DIR=${lib.makeBinPath [tor]}"
```
