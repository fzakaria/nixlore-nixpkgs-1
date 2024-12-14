From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Sat, 14 Dec 2024 06:01:51 +0000
Message-ID: <334750.rc1884835847@nixpkgs.nixlore.dev>
In-Reply-To: <334750.rc1835480984@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev> <334750.rc1835480984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r1884835847
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Needed to get openssl-sys to use pkg-config.
> +  env.OPENSSL_NO_VENDOR = 1;
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];

`darwin.apple_sdk.frameworks` is a package set. We also don't use `pkgs` as input and instead specify the individual packages. Though now that I think about it again, it is not that important here, since usually nothing in darwin is overriden.
