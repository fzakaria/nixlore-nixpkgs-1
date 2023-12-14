From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2023.2.4 -> 2023.10.24
Date: Thu, 14 Dec 2023 21:04:44 +0000
Message-ID: <266877.rc1427282704@nixpkgs.nixlore.dev>
In-Reply-To: <266877.patch.2039ace2f400@nixpkgs.nixlore.dev>
References: <266877@nixpkgs.nixlore.dev> <266877.patch.2039ace2f400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266877#discussion_r1427282704
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
> @@ -47,7 +47,7 @@ in buildPythonApplication rec {
>      # and to call setup.py.
>      # It would use sys.executable, which in our case points to a python that
>      # does not have the required dependencies.
> -    substituteInPlace pipenv/core.py \
> +    substituteInPlace pipenv/utils/virtualenv.py \

For such an important package it would be good to have a test which verifies that this sort of patching has done the right thing.
