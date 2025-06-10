From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mir-eval: fix build, enable tests, refactor & clean
Date: Tue, 10 Jun 2025 17:51:10 +0000
Message-ID: <415421.rc2138474408@nixpkgs.nixlore.dev>
In-Reply-To: <415421.patch.58cb4eefc3fb@nixpkgs.nixlore.dev>
References: <415421@nixpkgs.nixlore.dev> <415421.patch.58cb4eefc3fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415421#discussion_r2138474408
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mir-eval/default.nix b/pkgs/development/python-modules/mir-eval/default.nix
> @@ -1,33 +1,53 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "mir-eval";
>    version = "0.8.2";
> -  format = "setuptools";
> +  pyproject = true;
>  
> -  src = fetchPypi {

Personal preference to use the same source as relied on by `pip` by default, but I assume changing from fetchPypi to fetchFromGitHub is due to good reasons.
