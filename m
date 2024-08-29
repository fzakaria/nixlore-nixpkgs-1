From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] weblate: address additional review on package and dependencies
Date: Thu, 29 Aug 2024 16:38:16 +0000
Message-ID: <338217.rc1736673755@nixpkgs.nixlore.dev>
In-Reply-To: <338217.rc1736634356@nixpkgs.nixlore.dev>
References: <338217@nixpkgs.nixlore.dev> <338217.rc1736634356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338217#discussion_r1736673755
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
> @@ -13,15 +14,17 @@ buildPythonPackage rec {
> [...]
> -    sha256 = "sha256-qGpGraRZFVaW1Jys24qvfPo5WDg7Q/fhvm44JH8ulVw=";
> +    hash = "sha256-qGpGraRZFVaW1Jys24qvfPo5WDg7Q/fhvm44JH8ulVw=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
> +    setuptools
>      gettext

Though it's required at build time. Should I move it into nativeBuildInputs then?
