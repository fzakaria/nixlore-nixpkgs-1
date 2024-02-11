From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fastembed: fix build
Date: Sun, 11 Feb 2024 21:42:39 +0000
Message-ID: <288119.rc1485670294@nixpkgs.nixlore.dev>
In-Reply-To: <288119.patch.fffc747c7d4e@nixpkgs.nixlore.dev>
References: <288119@nixpkgs.nixlore.dev> <288119.patch.fffc747c7d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288119#discussion_r1485670294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastembed/default.nix b/pkgs/development/python-modules/fastembed/default.nix
> @@ -26,9 +30,13 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [
>      poetry-core
> +    pythonRelaxDepsHook
> +    setuptools

Not sure why you're adding setuptools.

https://github.com/qdrant/fastembed/blob/v0.1.2/pyproject.toml#L35-L37
