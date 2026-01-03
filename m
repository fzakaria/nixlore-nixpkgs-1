From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-keycloak: 7.0.2 -> 7.1.1
Date: Sat, 03 Jan 2026 20:52:36 +0000
Message-ID: <418687.rc2659144906@nixpkgs.nixlore.dev>
In-Reply-To: <418687.rc2659138213@nixpkgs.nixlore.dev>
References: <418687@nixpkgs.nixlore.dev> <418687.rc2659138213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418687#discussion_r2659144906
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-property/default.nix b/pkgs/development/python-modules/async-property/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  disabledTests = lib.optionals (pythonAtLeast "3.14") [ "test_descriptor" ];
> +
> +  meta = {
> +    description = "Python decorator for async properties";
> +    homepage = "https://async-property.readthedocs.io/";
> +    changelog = "https://github.com/ryananguiano/async_property/raw/${src.rev}/HISTORY.rst";

What is the advantage of this change?

The current version evaluates to https://github.com/ryananguiano/async_property/raw/refs/tags/v0.2.2/HISTORY.rst, and also continues to work as expected in case `src` is changed to pin an unstable version by setting `src.rev` to a specific commit hash.
