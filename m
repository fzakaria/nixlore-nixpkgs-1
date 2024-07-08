From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Mon, 08 Jul 2024 10:58:10 +0000
Message-ID: <305391.rc1668422886@nixpkgs.nixlore.dev>
In-Reply-To: <305391.patch.248ffcefe6c4@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev> <305391.patch.248ffcefe6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#discussion_r1668422886
X-GitHub-Login: SuperSandro2000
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

```suggestion
  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
```
