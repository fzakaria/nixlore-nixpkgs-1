From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Mon, 08 Jul 2024 11:26:34 +0000
Message-ID: <291282.rc1668457107@nixpkgs.nixlore.dev>
In-Reply-To: <291282.rc1668442573@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev> <291282.rc1668442573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#discussion_r1668457107
X-GitHub-Login: reckenrode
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

Dealing with SDK versions should hopefully get better in the future, but right now it can be a pain. 😕

As a rule of thumb, go with the unversioned references unless the SDK is missing symbols from a newer one. If it’s missing symbols, hope use the 11.0 SDK and hope that’s good enough. There are a few things that require the 12.0 SDK at least, which can’t be built right now.
