From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: automate pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 10:47:46 +0000
Message-ID: <319432.rc1638000999@nixpkgs.nixlore.dev>
In-Reply-To: <319432.patch.dcbea14e571d@nixpkgs.nixlore.dev>
References: <319432@nixpkgs.nixlore.dev> <319432.patch.dcbea14e571d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319432#discussion_r1638000999
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -290,6 +295,8 @@ let
>      ] ++ optionals (python.pythonAtLeast "3.3") [
>        # Optionally enforce PEP420 for python3
>        pythonNamespacesHook
> +    ] ++ lib.optionals (isTrue (attrs.pythonRelaxDeps or false) || isNonEmptyList (attrs.pythonRelaxDeps or []) || isNonEmptyList (attrs.pythonRemoveDeps or [])) [

`pythonRemoveDeps` can also be set as a boolean.
