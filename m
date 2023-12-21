From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Thu, 21 Dec 2023 10:49:42 +0000
Message-ID: <271597.rc1433905615@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1415392938@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1415392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1433905615
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1471,9 +1471,11 @@ with python311Packages;
>  buildPythonPackage rec {
>    name = "mypackage";
>    src = ./path/to/package/source;
> -  propagatedBuildInputs = [
> +  dependencies = [

I think `(python)buildSystemDependencies` would be maximally confusing, given that "build-system.requires" in pyproject.toml is something entirely different (see above)

`dependencies` seems perfectly fine to me, mostly because that's what modern python calls it. A python prefix can be seen as implied as its an argument to a function called `buildPythonPackage`.
