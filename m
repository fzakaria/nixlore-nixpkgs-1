From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix docs: remove `with lib;` from example code
Date: Sat, 09 Mar 2024 06:32:37 +0000
Message-ID: <293767.rc1518490466@nixpkgs.nixlore.dev>
In-Reply-To: <293767.rc1514661595@nixpkgs.nixlore.dev>
References: <293767@nixpkgs.nixlore.dev> <293767.rc1514661595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293767#discussion_r1518490466
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -130,12 +130,12 @@ buildPythonPackage rec {
> [...]
>      description = "Framework for writing tests";
>      homepage = "https://github.com/pytest-dev/pytest";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ domenkozar lovek323 madjar lsix ];
>    };
>  }

> Also, as said by eclairevoyant in [#208242 (comment)](https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1700396671), the documentation encourages that reckless use of `with lib;`.

NB my comment was merely meant to point out that the docs were inconsistent with the tracking issue, and that inconsistency should be rectified, because I'd like to avoid future back-and-forth in PR reviews or otherwise avoidable PR churn.

Despite being a `with`-hater myself, I do not have a strong opinion on `meta = with lib;` in nixpkgs, other than avoiding that pattern seems less contentious than using it. (`with lib;` at the top of a file should obviously be discouraged.)
