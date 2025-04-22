From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.linien-common: fix build
Date: Tue, 22 Apr 2025 10:31:29 +0000
Message-ID: <397157.rc2053833880@nixpkgs.nixlore.dev>
In-Reply-To: <397157.rc2051780287@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev> <397157.rc2051780287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157#discussion_r2053833880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -35,9 +35,9 @@ buildPythonPackage rec {
>  
>    dependencies = [
>      importlib-metadata
> -    numpy
> +    numpy_1
>      rpyc
> -    scipy
> +    (scipy.override { runtimeNumpy = numpy_1; })

I sort of discussed this dilemma at [this discourse thread](https://discourse.nixos.org/t/several-comments-about-priorities-and-new-policies-in-the-python-ecosystem/51790), and I was convinced eventually that indeed the ideal is to separate the runtime dependencies from the build Numpy as much as possible, much more then we do today. However, I also think that we shouldn't artificially implement this separation only for `scipy`. Anyway, remembering the discussion linked above, I realized what is the proper solution for the issue:

- https://github.com/NixOS/nixpkgs/pull/400799
