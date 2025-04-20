From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.linien-common: fix build
Date: Sun, 20 Apr 2025 18:12:03 +0000
Message-ID: <397157.rc2051780287@nixpkgs.nixlore.dev>
In-Reply-To: <397157.patch.bd737b3ba788@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev> <397157.patch.bd737b3ba788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157#discussion_r2051780287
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

Why not simply `scipy.override { numpy = numpy_1;}`?
