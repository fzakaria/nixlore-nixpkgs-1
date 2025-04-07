From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mkdocs-simple-blog: init at 0.2.0
Date: Mon, 07 Apr 2025 13:17:05 +0000
Message-ID: <396753.rc2031223789@nixpkgs.nixlore.dev>
In-Reply-To: <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
References: <396753@nixpkgs.nixlore.dev> <396753.patch.88fbfdc07605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396753#discussion_r2031223789
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-pzoQb5cBzd7Gt2jbai4cr37i5n30y0lfaukhQETSsjA=";
> +  };
> +  build-system = [ mkdocs ];
> +  dependencies = [
> +    setuptools
> +    mkdocs
> +  ];

```diff
- build-system = [ mkdocs ];
+ build-system = [ setuptools ];

- dependencies = [ setuptools mkdocs ];
+ dependencies = [ mkdocs ];
```

You can read up on the role of each argument to `buildPythonPackage` [here](https://github.com/NixOS/nixpkgs/blob/73ae8b5a5650627ef78818e120bc9a83c414e885/pkgs/development/interpreters/python/mk-python-derivation.nix#L126)
