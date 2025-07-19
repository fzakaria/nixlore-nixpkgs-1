From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Sat, 19 Jul 2025 15:36:59 +0000
Message-ID: <423311.rc2217350629@nixpkgs.nixlore.dev>
In-Reply-To: <423311.patch.9522316d4f3d@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev> <423311.patch.9522316d4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#discussion_r2217350629
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-github-copilot/default.nix b/pkgs/development/python-modules/llm-github-copilot/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ llm ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];

The test suite has addition dependencies `pytest-vcr` and `pytest-asyncio`.


```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    writableTmpDirAsHomeHook
    pytest-vcr
    pytest-asyncio
  ];
```

Of course those also needed to add as arguments to the package at the top.
