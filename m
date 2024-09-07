From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-io-cli: init at 4.0.2
Date: Sat, 07 Sep 2024 07:45:53 +0000
Message-ID: <327613.rc1747994677@nixpkgs.nixlore.dev>
In-Reply-To: <327613.rc1685039717@nixpkgs.nixlore.dev>
References: <327613@nixpkgs.nixlore.dev> <327613.rc1685039717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327613#discussion_r1747994677
X-GitHub-Login: Aleksanaa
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

Seems some crates are making TLS connections by curl instead of openssl on darwin.
