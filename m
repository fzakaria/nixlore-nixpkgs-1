From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.natural: init at 0.2.0
Date: Wed, 12 Jun 2024 15:35:45 +0000
Message-ID: <318827.rc1636697281@nixpkgs.nixlore.dev>
In-Reply-To: <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
References: <318827@nixpkgs.nixlore.dev> <318827.patch.b2d959d25b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318827#discussion_r1636697281
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natural/default.nix b/pkgs/development/python-modules/natural/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tehmaze";
> +    repo = "natural";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-DERFKDGVUPcjYAxiTYWgWkPp+Myd/9CNytQWgRya570=";
> +  };
> +
> +  buildInputs = [ django ];

```suggestion
  nativeCheckInputs = [ django ];
```
https://github.com/tehmaze/natural/blob/4d41ed6708965420ad884339e0e9ca5f089b2202/requirements_development.txt#L1
`Django` is not marked as a runtime dependency.
