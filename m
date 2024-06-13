From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: automate pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 13:58:52 +0000
Message-ID: <319432.rc1638271882@nixpkgs.nixlore.dev>
In-Reply-To: <319432.rc1638191474@nixpkgs.nixlore.dev>
References: <319432@nixpkgs.nixlore.dev> <319432.rc1638191474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319432#discussion_r1638271882
X-GitHub-Login: natsukium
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

We have no type to prevent them (string/int/null/etc), but such values should not be set in the first place.
Since it is not a heavy hook, adding it by mistake is not so bad, IMO.
