From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.x-transformers: init at 1.32.2
Date: Wed, 07 Aug 2024 07:25:40 +0000
Message-ID: <332726.rc1706515535@nixpkgs.nixlore.dev>
In-Reply-To: <332726.rc1706089498@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev> <332726.rc1706089498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726#discussion_r1706515535
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-NUIlJ+N2/6kz3rI0oc7bfYVWnMkZhvfljQ6zSwBPkWo=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  nativeBuildInputs = [
> +    wheel
> +    pytest-runner
> +  ];

Please apply a patch and remove such a dependency.

> The pythonRelaxDepsHook has no effect on build time dependencies, such as those specified in build-system. If a package requires incompatible build time dependencies, they should be removed in postPatch through substituteInPlace or similar.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook
