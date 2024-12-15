From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Sun, 15 Dec 2024 14:54:10 +0000
Message-ID: <363932.rc1885730620@nixpkgs.nixlore.dev>
In-Reply-To: <363932.patch.95897d2b15c5@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev> <363932.patch.95897d2b15c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#discussion_r1885730620
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustls-libssl/package.nix b/pkgs/by-name/ru/rustls-libssl/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pkg-config # for openssl-sys
> +    llvmPackages.lld # build.rs specifies LLD as linker
> +  ];
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  doCheck = false; # TODO: can't find libcrypto

```suggestion
  preCheck = ''
    # tests dlopen libcrypto.so.3
    export LD_LIBRARY_PATH=${lib.makeLibraryPath [ openssl ]}
  '';
```
If the tests are indeed supposed to open openssl's libcrypto.
