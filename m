From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 17 Apr 2025 09:58:37 +0000
Message-ID: <388735.rc2048635225@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2048600178@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2048600178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2048635225
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      withTransformers
> +      accelerate
> +      datasets
> +      huggingface_hub
> +      pandas
> +      fire
> +      tqdm
> +    ];

This was suggested in https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2006208366 by @Sigmanificient .

The [pyproject.toml](https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2006208366) contains:
```toml
dependencies = [
    "torch>=2.4",
    'triton>=3.0.0 ; platform_system != "Darwin"',
]

[project.optional-dependencies]
test = [
    "pytest",
    "pytest-sugar",
    "setuptools>=77.0.3",
]
transformers = [
    "transformers>=4.48.2",
]

all = [
    "cut-cross-entropy[transformers]",
    'deepspeed>=0.15.1 ; platform_system != "Darwin"',
    "accelerate>=0.34.2",
    "datasets>=3.1.0",
    "huggingface_hub>=0.26.2",
    "pandas",
    "fire",
    "tqdm",
]

dev = [
    "cut-cross-entropy[all,test]",
    "build",
    "twine",
    "pre-commit",
    "pytest-xdist",
]
```
