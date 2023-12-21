From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Thu, 21 Dec 2023 10:53:44 +0000
Message-ID: <271597.rc1433910138@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1415391179@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1415391179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1433910138
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -299,12 +299,12 @@ python3Packages.buildPythonApplication rec {
>      hash  = "sha256-Pe229rT0aHwA98s+nTHQMEFKZPo/yw6sot8MivFDvAw=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [

That's a tricky one because this attribute conflates `build-system` an attribute set with two keys,  `.requires`, a list, and `.backend`, a string, into a single list and so the name becomes confusing. I'd suggest to include `requires` here as well, so i.e.

* `build-system-requires`
* or `buildSystemRequires` to stay consistent with nix love for camelCasing :)
