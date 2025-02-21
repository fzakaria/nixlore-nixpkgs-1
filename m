From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Fri, 21 Feb 2025 09:41:12 +0000
Message-ID: <371541.rc1965173925@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1962338033@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1962338033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1965173925
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -7,18 +7,18 @@
> [...]
> -  tatsu,
> +  tatsu-lts,
>  }:
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "beanquery";
> -  version = "0.1.0";
> +  version = "0.1.0-unstable-2025-01-10";

> Can we ask upstream to cut a release?

Someone already did at https://github.com/beancount/beanquery/issues/226#issuecomment-2614649306

Upstream suggested to use version 0.1.0 that requires `tatsu >= 5.7.4, < 5.8.0` which is not present in nixpkgs, using `pythonRelaxDepsHook` doesn't work, because beanquery fails to build with original tatsu v5.13.1 (non-LTS one) that is packaged in nixpkgs.
