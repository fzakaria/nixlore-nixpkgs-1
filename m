From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Wed, 19 Jun 2024 14:38:45 +0000
Message-ID: <317781.rc1646323268@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1638443328@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1638443328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1646323268
X-GitHub-Login: kiike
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

Thanks for the review: ! I am part of the team working on this package. Regarding your point on having `openssl` in `nativeBuildInputs`, I'd like to clarify it's there to solve a linking failure while cross-compiling with a clang stdenv. If you'd like to reproduce, you can try removing and re-adding the `openssl` dependency in `nativeBuildInputs` and testing with the command in:
```sh
nix-build -I nixpkgs=$NIXPKGS_DIR -E 'with import <nixpkgs> {}; pkgsCross.aarch64-multiplatform.librandombytes.override({stdenv = clangStdenv;})' 
```
