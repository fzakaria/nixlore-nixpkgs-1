From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytest-docker: init at 3.1.1
Date: Thu, 01 Aug 2024 02:35:26 +0000
Message-ID: <331359.rc1699313684@nixpkgs.nixlore.dev>
In-Reply-To: <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
References: <331359@nixpkgs.nixlore.dev> <331359.patch.357094c16fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331359#discussion_r1699313684
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    attrs
> +    pytest
> +  ];

```suggestion
  buildInputs = [ pytest ];

  dependencies = [ attrs ];
```
To make it easily overridable, `pytest` should be added to `buildInputs`.
See other pytest plugins.
