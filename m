From: "ches" <ches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Mon, 15 Jan 2024 07:52:19 +0000
Message-ID: <271597.rc1452022862@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1452022862
X-GitHub-Login: ches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -44,6 +44,14 @@
> [...]
>  
> +# Python module dependencies.
> +# These are named after PEP-621.
> +, dependencies ? []
> +, optional-dependencies ? {}
> +
> +# Python PEP-517 build systems.
> +, build-system ? []  # Note the naming being singular. This is in line with PEP-518.

The comment dances around @phaer's point in above remarks that `build-system.requires` is the true list that we're modeling.

(I mention this mainly to flag cleaning up the comment when naming decisions are ironed out).
