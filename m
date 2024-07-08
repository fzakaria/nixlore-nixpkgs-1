From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Mon, 08 Jul 2024 11:17:41 +0000
Message-ID: <291282.rc1668447312@nixpkgs.nixlore.dev>
In-Reply-To: <291282.rc1668442573@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev> <291282.rc1668442573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#discussion_r1668447312
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
> @@ -1,42 +1,56 @@
> [...]
> +    "doc"
> +  ];
>  
>    strictDeps = true;
>    propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.CoreServices
> +  ];

Good to know I thought that 11.0 SDK was preferred in all cases. Thanks a lot for the detailed explanation.
