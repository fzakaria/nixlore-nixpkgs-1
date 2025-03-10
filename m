From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] is-fast: init at 0.1.3
Date: Mon, 10 Mar 2025 19:54:08 +0000
Message-ID: <388004.rc1987930995@nixpkgs.nixlore.dev>
In-Reply-To: <388004.patch.3012179e66b0@nixpkgs.nixlore.dev>
References: <388004@nixpkgs.nixlore.dev> <388004.patch.3012179e66b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388004#discussion_r1987930995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/is-fast/package.nix b/pkgs/by-name/is/is-fast/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    oniguruma
> +  ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    RUSTONIG_SYSTEM_LIBONIG = true;
> +  };
> +

```suggestion

  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
  # Error creating config directory: Operation not permitted (os error 1)
  # Using writableTmpDirAsHomeHomeHook is not working
    "--skip=generate_config::tests::test_run_creates_config_file"
  ];

```
