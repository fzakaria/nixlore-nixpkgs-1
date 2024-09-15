From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sun, 15 Sep 2024 15:05:19 +0000
Message-ID: <337953.rc1760069085@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1760069085
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zulip-emoji-mapping/package.nix b/pkgs/by-name/zu/zulip-emoji-mapping/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-logm5uAnLAcFqI7mUxKEO9ZmHqRkd6CFiCW4B5tqZzg=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    poetry-core
> +    setuptools
> +  ];

```suggestion
    setuptools
  ];
```
`setuptools` is needed because the upstream packages are incorrect.
You can use `setuptools` as [a fallback](https://setuptools.pypa.io/en/latest/build_meta.html#what-is-it) since `zulip-emoji-mapping` is simple enough, or you can send a patch to the upstream to add the following `build-system` to pyproject.toml and use `poetry-core`.
In any case, please leave some comments.

```
[build-system]
requires = ["poetry-core>=1.0.0"]
build-backend = "poetry.core.masonry.api"
```
https://python-poetry.org/docs/pyproject/#poetry-and-pep-517
