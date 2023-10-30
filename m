From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Mon, 30 Oct 2023 21:41:46 +0000
Message-ID: <263048.rc1376832458@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1376819262@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1376819262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1376832458
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
> @@ -45,6 +46,7 @@ buildPythonPackage rec {
>      scipy
>      scs
>      setuptools
> +    pybind11

Well `pybind11` is mostly used in the build phase, so unless cvxpy is building more native extensions at runtime, it doesn't need it. That's also the reason I asked about it in relation to the `torch` expression
