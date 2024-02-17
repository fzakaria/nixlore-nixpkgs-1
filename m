From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Sat, 17 Feb 2024 12:51:47 +0000
Message-ID: <271597.rc1493331989@nixpkgs.nixlore.dev>
In-Reply-To: <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.patch.4d0cca465476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1493331989
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -299,13 +304,14 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
> -  propagatedBuildInputs = with python3Packages; [
> -    tornado
> -    python-daemon
> +  dependencies = [
> +    python3Packages.tornado
> +    python3Packages.python-daemon
>    ];

I don't think moving away from recommending `with python3Packages` is very ergonomic.
