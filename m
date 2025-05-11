From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Sun, 11 May 2025 20:12:42 +0000
Message-ID: <388514.rc2083611149@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2083611149
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    python3
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    fw-ectool
> +    setuptools
> +    jsonschema
> +  ];

```suggestion
  build-system = with python3Packages; [ setuptools ];

  dependencies = with python3Packages; [ jsonschema ];
```

Why did you add `fw-ectool` here? It is neither specified in the upstream pyproject.toml nor is it a python package.
