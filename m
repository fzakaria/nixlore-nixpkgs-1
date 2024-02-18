From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Sun, 18 Feb 2024 07:28:55 +0000
Message-ID: <271597.rc1493636504@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1493331989@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1493331989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1493636504
X-GitHub-Login: adisbladis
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

Sure, not gonna argue over that.
It was easier to restore it to not use `with` during a rebase.
