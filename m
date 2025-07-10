From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:48:32 +0000
Message-ID: <402019.rc2197787143@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197787143
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11-mkdoc/default.nix b/pkgs/development/python-modules/pybind11-mkdoc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-rXcJkOrxOGr1Ou+BuQYZzJTw8BV3h71/uYkpnMbP3Q0=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];
> +  propagatedBuildInputs = [
> +    docutils
> +    libclang
> +  ];

```suggestion
  build-system = [ flit-core ];
  dependencies = [
    docutils
    libclang
  ];
```

python packages are weird and use different naming. I think there's some additional handling that happens when you name things correctly.
