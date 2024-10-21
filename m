From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Mon, 21 Oct 2024 13:22:10 +0000
Message-ID: <339782.rc1808815878@nixpkgs.nixlore.dev>
In-Reply-To: <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1808815878
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-K0Hx6EJYyPJZA+FLIj44BtUuZZOqWW2DUJt1QbeZyu0=";
> +  };
> +
> +  # Checks run with the release build
> +  postPatch = ''
> +    substituteInPlace alioth/src/utils/utils.rs \
> +      --replace-fail "debug_assert_eq!" "assert_eq!"

Not sure this is the right fix — upstream intentionally doesn't want those asserts running at runtime.

Maybe we should set `checkType = "debug"`, with a comment?
