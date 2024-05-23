From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] meson: replace hardcoded python command
Date: Thu, 23 May 2024 19:45:23 +0000
Message-ID: <313977.rc1612222780@nixpkgs.nixlore.dev>
In-Reply-To: <313977.rc1612199202@nixpkgs.nixlore.dev>
References: <313977@nixpkgs.nixlore.dev> <313977.rc1612199202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313977#discussion_r1612222780
X-GitHub-Login: Sigmanificient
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

The package already has  `python3.interpreter` at some other places, we i think it would make sense to use it too here

![image](https://github.com/NixOS/nixpkgs/assets/53050011/d7ffc057-7a80-4b50-99aa-c8ac539ebd67)
