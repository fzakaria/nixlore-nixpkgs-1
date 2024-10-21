From: "Lencerf" <Lencerf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Mon, 21 Oct 2024 18:03:59 +0000
Message-ID: <339782.rc1809262976@nixpkgs.nixlore.dev>
In-Reply-To: <339782.rc1808815878@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.rc1808815878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1809262976
X-GitHub-Login: Lencerf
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

> I am familiar with `checkType = "debug"`

Ops, I missed `not` 😂
