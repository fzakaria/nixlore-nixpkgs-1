From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Mon, 08 Jul 2024 15:33:34 +0000
Message-ID: <317781.rc1668865249@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1638443328@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1638443328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1668865249
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  patches = [ ./environment-variable-tools.patch ];
> +
> +  nativeBuildInputs = [
> +    openssl
> +    python3
> +  ];
> +
> +  buildInputs = [ openssl ];

Removing openssl from `nativeBuildInputs` works if we build from `#pkgsCross.aarch64-multiplatform.pkgsLLVM.librandombytes`. `stdenv.clang` has something to do with its linker that requires openssl `nativeBuildInputs`, but it seems like a big timesink to try and figure that out when `pkgsLLVM` works.
