From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svix-cli: 0.21.1 -> 1.58.1
Date: Sat, 05 Jul 2025 10:48:16 +0000
Message-ID: <383440.rc2187089708@nixpkgs.nixlore.dev>
In-Reply-To: <383440.patch.7288c107748a@nixpkgs.nixlore.dev>
References: <383440@nixpkgs.nixlore.dev> <383440.patch.7288c107748a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383440#discussion_r2187089708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svix-cli/package.nix b/pkgs/by-name/sv/svix-cli/package.nix
> @@ -1,47 +1,59 @@
> [...]
> +      openssl
> +      protobuf
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreServices
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];

Are those really required after the apple SDK refactor? I think they are not.
