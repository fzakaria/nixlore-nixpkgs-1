From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: fix darwin build
Date: Fri, 08 Nov 2024 14:52:09 +0000
Message-ID: <353764.rc1834529393@nixpkgs.nixlore.dev>
In-Reply-To: <353764.rc1831099123@nixpkgs.nixlore.dev>
References: <353764@nixpkgs.nixlore.dev> <353764.rc1831099123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353764#discussion_r1834529393
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/trunk/default.nix b/pkgs/development/tools/trunk/default.nix
> @@ -20,9 +20,8 @@ rustPlatform.buildRustPackage rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = if stdenv.hostPlatform.isDarwin
> -    then [ CoreServices SystemConfiguration ]
> -    else [ openssl ];
> +  buildInputs = [ openssl ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ CoreServices SystemConfiguration ];

Done, and confirmed that it works - thanks!
