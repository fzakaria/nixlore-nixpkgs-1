From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{cymem,spacy-transformers}: modernize
Date: Fri, 26 Apr 2024 15:25:54 +0000
Message-ID: <306990.rc1581194922@nixpkgs.nixlore.dev>
In-Reply-To: <306990.patch.bdc4d4d03674@nixpkgs.nixlore.dev>
References: <306990@nixpkgs.nixlore.dev> <306990.patch.bdc4d4d03674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306990#discussion_r1581194922
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
> @@ -20,7 +21,8 @@ buildPythonPackage rec {
>      hash = "sha256-e4lgV39lwC2Goqmd8Jjra+znuCpxsv2IsRXfFbQkGN8=";
>    };
>  
> -  propagatedBuildInputs = [
> +  build-system = [
> +    setuptools
>      cython

I thought for a moment that cython actually was a runtime dependency (I was confused about what the package does), but skimming through their code that doesn't appear to be the case
