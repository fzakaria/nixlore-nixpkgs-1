From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Sun, 04 May 2025 06:37:15 +0000
Message-ID: <402167.rc2072533388@nixpkgs.nixlore.dev>
In-Reply-To: <402167.rc2072424566@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev> <402167.rc2072424566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2072533388
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -36,17 +36,31 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> +  # Some tests fail when types aren't explicitly specified, but which can't be
> +  # reproduced inside the REPL.
> +  # Likely related to https://github.com/evcxr/evcxr/issues/295
> +  postConfigure = ''
> +    substituteInPlace evcxr/tests/integration_tests.rs \
> +      --replace-fail "let var2 = String" "let var2: String = String"           `# code_completion` \

> does this only happen in the tests?

Yes

> Also in the final program?

No. Tested it there as well and I can't reproduce the errors.

> this seems OK on stable

Then we probably know that something went wrong between Rust 1.82 and 1.86.

> having to write type hints everywhere seems a little painful.

The alternative would be to entirely disable the tests, but that seems a bit overkill to me since the tests themselves are fine.
