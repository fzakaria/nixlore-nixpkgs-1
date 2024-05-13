From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buckle: add darwin dependencies
Date: Mon, 13 May 2024 15:45:03 +0000
Message-ID: <311352.rc1598690803@nixpkgs.nixlore.dev>
In-Reply-To: <311352.patch.4a3e69530c71@nixpkgs.nixlore.dev>
References: <311352@nixpkgs.nixlore.dev> <311352.patch.4a3e69530c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311352#discussion_r1598690803
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckle/package.nix b/pkgs/by-name/bu/buckle/package.nix
> @@ -12,13 +18,18 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-eWhcDzw+6I5N0dse5avwhcQ/y6YZ6b3QKyBwWBrA/xo=";
>    };
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

Actual fix, rest is just formatting
