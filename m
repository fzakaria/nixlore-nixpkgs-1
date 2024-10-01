From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 01 Oct 2024 11:18:21 +0000
Message-ID: <345554.rc1782587741@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1781509595@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1781509595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1782587741
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    nativeBuildInputs = with rustPlatform; [
> +      maturinBuildHook
> +      cargoSetupHook
> +    ];
> +
> +    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
> +    pythonImportsCheck = [ "unblob_native" ];

Moved it to its own package, so unblob's `flake.nix` can override it.
