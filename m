From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Mon, 08 Jul 2024 16:57:14 +0000
Message-ID: <305391.rc1668979956@nixpkgs.nixlore.dev>
In-Reply-To: <305391.rc1668422886@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev> <305391.rc1668422886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#discussion_r1668979956
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    src = finalAttrs.src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";
> +    hash = "sha256-gDQ9AFrJuV7SrzKCAHQBkKj6clXuPLO0DHhnvcBqRLs=";
> +  };
> +
> +  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

Thanks! I missed the check failures on Darwin
