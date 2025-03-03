From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Mon, 03 Mar 2025 12:49:31 +0000
Message-ID: <380503.rc1977468165@nixpkgs.nixlore.dev>
In-Reply-To: <380503.rc1976952231@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev> <380503.rc1976952231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#discussion_r1977468165
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  buildInputs = [
> +    curl
> +    libgit2
> +    oniguruma
> +    openssl
> +    sqlite
> +    zlib
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];

> Are you sure? If I remember correctly it is needed when using openssl and some other dependencies such as `ring`

If it's a regular darwin framework library, then you should be able to omit it.
Can you give it a try please?
