From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.kserve: 0.14.1 -> 0.15.0
Date: Sun, 06 Apr 2025 23:07:45 +0000
Message-ID: <394925.c2781717070@nixpkgs.nixlore.dev>
In-Reply-To: <394925@nixpkgs.nixlore.dev>
References: <394925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394925#issuecomment-2781717070
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `optional-dependencies.torch` refersa to non-existent `safetensors.optional-dependencies.torch`:
> 
> ```
> nix-repl> python3Packages.huggingface-hub.optional-dependencies.torch
> error:
>        … while evaluating the attribute 'huggingface-hub.optional-dependencies.torch'
>          at pkgs/development/python-modules/huggingface-hub/default.nix:74:5:
>            73|     ];
>            74|     torch = [
>              |     ^
>            75|       torch
> 
>        error: attribute 'optional-dependencies' missing
>        at pkgs/development/python-modules/huggingface-hub/default.nix:77:10:
>            76|       safetensors
>            77|     ] ++ safetensors.optional-dependencies.torch;
>              |          ^
>            78|     hf_transfer = [
> 
> nix-repl> python3Packages.huggingface-hub.optional-dependencies
> {
>   all = [ ... ];
>   cli = [ ... ];
>   fastai = [ ... ];
>   hf_transfer = [ ... ];
>   hf_xet = [ ... ];
>   inference = [ ... ];
>   tensorflow = [ ... ];
>   tensorflow-testing = [ ... ];
>   torch = «error: attribute 'optional-dependencies' missing»;
> }
> ```

Good catch! I opened https://github.com/NixOS/nixpkgs/pull/396682.
