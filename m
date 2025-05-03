From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Sat, 03 May 2025 16:27:16 +0000
Message-ID: <402167.rc2072424566@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2072424566
X-GitHub-Login: Ma27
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

I'm not sure I follow: does this only happen in the tests? Also in the final program? Because this seems OK on stable at least and having to write type hints everywhere seems a little painful.
