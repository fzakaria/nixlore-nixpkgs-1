From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Sun, 11 Feb 2024 02:32:25 +0000
Message-ID: <285249.rc1485429771@nixpkgs.nixlore.dev>
In-Reply-To: <285249.rc1483147532@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev> <285249.rc1483147532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#discussion_r1485429771
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -247,6 +248,9 @@ in buildPythonPackage rec {
>    # Also avoids pytorch exporting the headers of pybind11
>    USE_SYSTEM_PYBIND11 = true;
>  
> +  # NB technical debt: building without NNPACK as workaround for missing `six`
> +  USE_NNPACK = 0;

- I'd be more wary of performance downgrades than of breakages, because breakages we do see, and benchmarks we don't run
- I'd be generally against the "fixes first, performance later" approach because Nixpkgs has been getting a misleading reputation for not ostensibly not optimizing their software/not being a serious option for hpc&c
- I'm leaning towards voting for the current solution, because I briefly looked into the NNPACK situation and it's cursed enough not to bother with it in this PR.
- I think fixing NNPACK would require rewriting the derivation so we can pass `cmakeFlags`, getting rid of the respective git-submodule, and packaging `NNPACK` separately (with a patch for `find_package`-compatibility).
