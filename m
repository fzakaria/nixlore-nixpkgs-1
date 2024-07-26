From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for pypy
Date: Fri, 26 Jul 2024 01:59:52 +0000
Message-ID: <328711.rc1692400477@nixpkgs.nixlore.dev>
In-Reply-To: <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
References: <328711@nixpkgs.nixlore.dev> <328711.patch.b9ce0acebe54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328711#discussion_r1692400477
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -138,7 +166,7 @@ python3.pkgs.buildPythonApplication rec {
>      ''test cases/common/13 pch''
>    ]))
>    ++ [
> -    ''HOME="$TMPDIR" python ./run_project_tests.py''
> +    ''HOME="$TMPDIR" ${python3.executable} ./run_project_tests.py''

Usually this interpreter should be grabbed from `python3Packages`.
