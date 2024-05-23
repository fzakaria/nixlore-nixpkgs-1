From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] meson: replace hardcoded python command
Date: Thu, 23 May 2024 19:23:57 +0000
Message-ID: <313977.rc1612199202@nixpkgs.nixlore.dev>
In-Reply-To: <313977@nixpkgs.nixlore.dev>
References: <313977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313977#discussion_r1612199202
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -118,7 +118,7 @@ python3.pkgs.buildPythonApplication rec {
>      ''test cases/osx/7 bitcode''
>    ])
>    ++ [
> -    ''HOME="$TMPDIR" python ./run_project_tests.py''
> +    ''HOME="$TMPDIR" ${python3.interpreter} ./run_project_tests.py''

Shouldn’t this be using `python3.executable` instead to support cross-compilation?
I can’t really test this though because sadly pypy itself is broken :(
