From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.grpc: use shared system grpc
Date: Thu, 28 Dec 2023 20:35:51 +0000
Message-ID: <277292.rc1437871407@nixpkgs.nixlore.dev>
In-Reply-To: <277292.rc1437870984@nixpkgs.nixlore.dev>
References: <277292@nixpkgs.nixlore.dev> <277292.rc1437870984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277292#discussion_r1437871407
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +    ./skip-darwin-test.patch # https://github.com/grpc/grpc/pull/35403
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ grpc ];
>  
>    doCheck = true;
>    checkTarget = "test";

But this is out of scope of this PR, no ?
