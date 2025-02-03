From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Mon, 03 Feb 2025 17:57:53 +0000
Message-ID: <378111.rc1939804980@nixpkgs.nixlore.dev>
In-Reply-To: <378111.rc1938690516@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.rc1938690516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1939804980
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      "--skip=config::base::tests::test_secret_management"
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # Lazy instance has previously been poisoned
> +      "--skip=jetbrains::tests::test_capabilities"
> +      "--skip=jetbrains::tests::test_router_creation"
> +    ];
> +

Sorry, that was me. Correct instructions at https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#disabling-package-tests-disabling-package-tests
