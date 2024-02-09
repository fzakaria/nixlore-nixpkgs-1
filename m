From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Fri, 09 Feb 2024 15:47:07 +0000
Message-ID: <285249.rc1484498751@nixpkgs.nixlore.dev>
In-Reply-To: <285249.rc1483147532@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev> <285249.rc1483147532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#discussion_r1484498751
X-GitHub-Login: GaetanLepage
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

> Agreed, I suspect NNPACK is not the headlining feature for most users, myself also included. I think it makes for this to not be a blocker to merging.

I agree. I will then mark this comment as resolved.
