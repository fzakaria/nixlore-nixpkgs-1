From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.examples: init at 1.0.2
Date: Mon, 14 Oct 2024 07:52:14 +0000
Message-ID: <299322.rc1798931588@nixpkgs.nixlore.dev>
In-Reply-To: <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev> <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322#discussion_r1798931588
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/examples/default.nix b/pkgs/development/python-modules/examples/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = [
> +    pydantic_1
> +  ];

We are unable to propagate such a versioned package due to PYTHONPATH conflicts.
If it is introduced as a dependency of some application, it should be overridden in that derivation. Otherwise we cannot accept it in nixpkgs.

> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
