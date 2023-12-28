From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 17:21:12 +0000
Message-ID: <277292.rc1437794614@nixpkgs.nixlore.dev>
In-Reply-To: <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437794614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -1,19 +1,28 @@
> [...]
> +    ./use-pkgconfig.patch # https://github.com/grpc/grpc/pull/35404
> +    ./skip-darwin-test.patch # https://github.com/grpc/grpc/pull/35403
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ grpc ];
> +
> +  checkPhase = "NO_INTERACTON=yes make test";

Does `checkFlags` not work for `NO_INTERACTION`? If not, we should run `pre`/`postCheck` hooks here. And drop `checkTarget` since that is redundant.
