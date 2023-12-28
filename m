From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 13:30:43 +0000
Message-ID: <277292.rc1437669826@nixpkgs.nixlore.dev>
In-Reply-To: <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.patch.4be58c5f975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437669826
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -1,19 +1,38 @@
> [...]
> +  sourceRoot = "source/src/php/ext/grpc";
> +
> +  patches = [
> +    ./use-pkgconfig.patch # https://github.com/grpc/grpc/pull/35404
> +    ./skip-darwin-test.patch # https://github.com/grpc/grpc/pull/35403
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config grpc ];

I would expect grpc to be a runtime dependency.
