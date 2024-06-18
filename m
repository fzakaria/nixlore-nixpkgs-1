From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librandombytes: init at 20240318
Date: Tue, 18 Jun 2024 16:36:49 +0000
Message-ID: <317781.rc1644765119@nixpkgs.nixlore.dev>
In-Reply-To: <317781.rc1638443328@nixpkgs.nixlore.dev>
References: <317781@nixpkgs.nixlore.dev> <317781.rc1638443328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317781#discussion_r1644765119
X-GitHub-Login: Janik-Haag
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

```suggestion
  nativeBuildInputs = [ python3 ];

  buildInputs = [ openssl ];
```
Having openssl only in buildInputs seems to work fine for both native builds on x86-linux and cross compiling to aarch64-linux.
