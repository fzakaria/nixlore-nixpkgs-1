From: "Lencerf" <Lencerf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Mon, 21 Oct 2024 16:48:44 +0000
Message-ID: <339782.rc1809160881@nixpkgs.nixlore.dev>
In-Reply-To: <339782.rc1808815878@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.rc1808815878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1809160881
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

`debug_assert` was used because I think those assertion violations should be addressed at coding time and can be caught in tests (but I have to admit that current alioth test courage is very low). In `utils.rs`, `debug_assert_eq` is used in `align_up` and `align_down` to check the parameter `align`, and in most cases `align_up`/`align_down` take hard coded values. The only exception is in `search_pvh_note` of `xen.rs` where `align` comes from the input, I will fix that later (https://github.com/google/alioth/issues/174). 
In the future `debug_assert_eq` may appear in some performance critical paths (while currently they are not), replacing `debug_assert_eq` with `assert_eq` will affect runtime performance.

So in general, I do not think you should change `debug_assert_eq` to `assert_eq`. 

I am familiar with `checkType = "debug"`, is it some nix config?
