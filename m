From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 27 Sep 2024 16:27:57 +0000
Message-ID: <343184.rc1778880149@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1777978401@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1777978401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1778880149
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    pkg-config
> +    cmake
> +    perl
> +  ];
> +  buildInputs = [
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];

Adding `CoreServices` is used to resolve a build-time issue where the sandbox doesn't give the needed access automatically. So the second branch would be `stdenv.buildPlatform.isDarwin`.
