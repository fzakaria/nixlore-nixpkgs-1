From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-io-cli: init at 4.0.2
Date: Fri, 19 Jul 2024 22:01:33 +0000
Message-ID: <327613.rc1685039717@nixpkgs.nixlore.dev>
In-Reply-To: <327613.patch.c58f4c176772@nixpkgs.nixlore.dev>
References: <327613@nixpkgs.nixlore.dev> <327613.patch.c58f4c176772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327613#discussion_r1685039717
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-io-cli/package.nix b/pkgs/by-name/cr/crates-io-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-28tIN8iopTQzT1RooMiB4UUxk6bHbD9V7t/yecEkLpM=";
> +  };
> +
> +  cargoHash = "sha256-d2UKGI5CCN76KNAulGkkpw6aZTnEkCbEc1T3uPDmxC0=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];

Without `curl` building the package failed with `: ld: library not found for -lcurl` on `aarch64-darwin`.
Is it a darwin specific dependency?
```suggestion
  buildInputs = [
  	openssl
  	curl
  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
  	Security
  	SystemConfiguration
  ]);
```
