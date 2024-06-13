From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: automate pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 13:24:15 +0000
Message-ID: <319432.rc1638213471@nixpkgs.nixlore.dev>
In-Reply-To: <319432.rc1638191474@nixpkgs.nixlore.dev>
References: <319432@nixpkgs.nixlore.dev> <319432.rc1638191474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319432#discussion_r1638213471
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -290,6 +295,11 @@ let
>      ] ++ optionals (python.pythonAtLeast "3.3") [
>        # Optionally enforce PEP420 for python3
>        pythonNamespacesHook
> +    ] ++ lib.optionals (
> +      isTrue (attrs.pythonRelaxDeps or false) || isNonEmptyList (attrs.pythonRelaxDeps or []) ||
> +      isTrue (attrs.pythonRemoveDeps or false) || isNonEmptyList (attrs.pythonRemoveDeps or [])

I believe the `?` operator only checks for the existence of an attribute: [builtins.hasAttr](https://nix.dev/manual/nix/2.22/language/builtins#builtins-hasAttr)
Goal was to test if the value is a boolean (and true) or a list with items in it.
It shouldn't add the hook for invalid values (string/int/null/etc).
