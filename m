From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-update: refactor
Date: Tue, 17 Sep 2024 19:15:06 +0000
Message-ID: <342397.rc1763775684@nixpkgs.nixlore.dev>
In-Reply-To: <342397.patch.d5137d4d2e65@nixpkgs.nixlore.dev>
References: <342397@nixpkgs.nixlore.dev> <342397.patch.d5137d4d2e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342397#discussion_r1763775684
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
> @@ -1,42 +1,62 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "Mic92";
> +      repo = "nix-update";
> +      rev = "refs/tags/${self.version}";
> +      hash = "sha256-JXls4EgMDAWtd736nXS2lYTUv9QIjRpkCTimxNtMN7Q=";
> +    };
> +
> +    nativeBuildInputs = [ python3Packages.setuptools ];

```suggestion
    build-system = [ python3Packages.setuptools ];
```
