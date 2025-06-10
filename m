From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mir-eval: fix build, enable tests, refactor & clean
Date: Tue, 10 Jun 2025 18:41:30 +0000
Message-ID: <415421.rc2138558288@nixpkgs.nixlore.dev>
In-Reply-To: <415421.rc2138474408@nixpkgs.nixlore.dev>
References: <415421@nixpkgs.nixlore.dev> <415421.rc2138474408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415421#discussion_r2138558288
X-GitHub-Login: mweinelt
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

> It's generally preferable to fetch src directly from the repo and not from PyPI. Use fetchPypi when there's a clear technical reason to do so.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing
