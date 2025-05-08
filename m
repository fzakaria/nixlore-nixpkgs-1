From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Thu, 08 May 2025 09:22:13 +0000
Message-ID: <402167.rc2079265647@nixpkgs.nixlore.dev>
In-Reply-To: <402167.rc2072424566@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev> <402167.rc2072424566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2079265647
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

Oof wat.

Are both using the same cargo settings (i.e. release build and all that)?
If so, I think I'm fine to merge for now and observe... But still, meh.
