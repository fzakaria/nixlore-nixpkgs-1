From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.2.0
Date: Thu, 08 Feb 2024 15:16:54 +0000
Message-ID: <285249.rc1483147532@nixpkgs.nixlore.dev>
In-Reply-To: <285249.patch.6bcf3b890f49@nixpkgs.nixlore.dev>
References: <285249@nixpkgs.nixlore.dev> <285249.patch.6bcf3b890f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285249#discussion_r1483147532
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

What exactly are the implications? CC @samuela
