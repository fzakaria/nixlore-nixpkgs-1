From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flawz: init at 0.2.0
Date: Sat, 25 May 2024 05:28:52 +0000
Message-ID: <312751.rc1614362696@nixpkgs.nixlore.dev>
In-Reply-To: <312751.rc1613664872@nixpkgs.nixlore.dev>
References: <312751@nixpkgs.nixlore.dev> <312751.rc1613664872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312751#discussion_r1614362696
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flawz/package.nix b/pkgs/by-name/fl/flawz/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    hash = "sha256-cMieoxyTk+B4UkT/GFemnouvtVlhukmtu5e9S7KjM0k=";
> +  };
> +
> +  cargoHash = "sha256-oz8jA2p2dHHryGbgAEtBPSxQSKQiLHbpfMFdo1LjWos=";
> +
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +
> +  buildInputs = [ openssl sqlite ];

Ah, looks like there's also `darwin.apple_sdk.frameworks.CoreServices`... If you don't want to add support for darwin this time, just add `broken = stdenv.isDarwin; # needing some apple_sdk packages` to `meta`.
