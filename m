From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 2.0.1 -> 2.1.1
Date: Wed, 05 Mar 2025 19:19:24 +0000
Message-ID: <387217.rc1982057300@nixpkgs.nixlore.dev>
In-Reply-To: <387217.patch.166585287555@nixpkgs.nixlore.dev>
References: <387217@nixpkgs.nixlore.dev> <387217.patch.166585287555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387217#discussion_r1982057300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -100,7 +104,11 @@ buildPythonPackage rec {
> [...]
>        importlib-metadata
>      ]
> -    ++ cachecontrol.optional-dependencies.filecache;
> +    ++ [
> +      cachecontrol.optional-dependencies.filecache
> +      pbs-installer.optional-dependencies.download
> +      pbs-installer.optional-dependencies.install
> +    ];

```suggestion
    ++ cachecontrol.optional-dependencies.filecache
    ++ pbs-installer.optional-dependencies.download
    ++ pbs-installer.optional-dependencies.install;
```
and run nixfmt
