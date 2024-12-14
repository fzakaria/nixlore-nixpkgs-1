From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbdev: init at 2024-12-13
Date: Sat, 14 Dec 2024 01:29:14 +0000
Message-ID: <334750.rc1884704478@nixpkgs.nixlore.dev>
In-Reply-To: <334750.rc1835480984@nixpkgs.nixlore.dev>
References: <334750@nixpkgs.nixlore.dev> <334750.rc1835480984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334750#discussion_r1884704478
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbdev/package.nix b/pkgs/by-name/db/dbdev/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  # Needed to get openssl-sys to use pkg-config.
> +  env.OPENSSL_NO_VENDOR = 1;
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];

> And I think you want to avoid the top-level darwin attribute

What would you suggest instead / why's that?

Many packages seem to be using top-level darwin including well known ones like dpkg:
https://github.com/NixOS/nixpkgs/blob/6ff5642249be62131aed96fc50111a9eea834f91/pkgs/by-name/dp/dpkg/package.nix#L17
