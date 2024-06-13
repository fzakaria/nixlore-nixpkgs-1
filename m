From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: automate pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 13:44:57 +0000
Message-ID: <319432.rc1638248921@nixpkgs.nixlore.dev>
In-Reply-To: <319432.rc1638191474@nixpkgs.nixlore.dev>
References: <319432@nixpkgs.nixlore.dev> <319432.rc1638191474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319432#discussion_r1638248921
X-GitHub-Login: thiagokokada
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

> It shouldn't add the hook for invalid values (string/int/null/etc).

Is this really a big problem though? If yes, I think an explicit error would be better than silently ignoring the value.
