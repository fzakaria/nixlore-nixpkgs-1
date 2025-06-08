From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Sun, 08 Jun 2025 20:24:14 +0000
Message-ID: <405037.rc2134818766@nixpkgs.nixlore.dev>
In-Reply-To: <405037.rc2134426936@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.rc2134426936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2134818766
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      [ ]
> +      ++ lib.optionals (python.pythonOlder "3.10") [ "tests/test_orunion.py" ]
> +      ++ lib.optionals (python.pythonOlder "3.12") [ "tests/test_typealias.py" ];
> +
> +    pythonImportsCheck = [ "typedload" ];
> +  };
> +in
> +typedload

Well, mostly because I used a template for writing Nix derivations that I have used for simple test-like snippets for years... I guess I had seen it somewhere when I wrote my first one, but now that you mention it, it does not make much sense to use this pattern when there are no parameters passed. So yeah, fixed in 0f9707085d655e1fc51539fb1f0264e5ac48767d; thanks a lot for bringing this up and for all of your other very helpful suggestions!
