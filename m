From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Fri, 21 Mar 2025 11:20:42 +0000
Message-ID: <388735.rc2007370873@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2006215223@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2006215223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2007370873
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    peft
> +    huggingface-hub
> +    hf-transfer
> +    cut-cross-entropy
> +  ];
> +
> +  # The source repository contains no test
> +  doCheck = false;

Apparently, importing `unsloth-zoo` requires being able to import `unsloth`... which depends on `unsloth-zoo` at installation :roll_eyes: 

`lib/python3.12/site-packages/unsloth_zoo/__init__.py`:
```python
from importlib.util import find_spec
if find_spec("unsloth") is None:
    raise ImportError("Please install Unsloth via `pip install unsloth`!")
```
