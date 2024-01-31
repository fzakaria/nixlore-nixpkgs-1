From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.flufl-lock: 7.1.1 -> 8.0.2; python311Packages.flufl-i18n: 4.1.1 -> 5.0.2; rename
Date: Wed, 31 Jan 2024 22:56:23 +0000
Message-ID: <265198.rc1473579149@nixpkgs.nixlore.dev>
In-Reply-To: <265198.rc1381706899@nixpkgs.nixlore.dev>
References: <265198@nixpkgs.nixlore.dev> <265198.rc1381706899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265198#discussion_r1473579149
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
> @@ -77,6 +77,12 @@ buildPythonPackage rec {
>    # 'runner' scripts.
>    dontWrapPythonPrograms = true;
>  
> +  # `setup.py check` causes a strange error.
> +  # error: Command '['/nix/store/s6fgyqbk8vn1014daznm5kqx90xdn86x-python3-3.10.13/bin/python3.10', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp9yk3_jzi', '--quiet', 'flufl.lock>=5.1']' returned non-zero exit status 1.
> +  # There are so many network related errors and it is difficult to run pytestCheckHook.
> +  # (1822 failed, 164 passed, 2 xfailed, 26 warnings, 11 errors)
> +  doCheck = false;

others have a similar issue with flufl switching to pdm: https://github.com/iterative/dvc/issues/9654

if we drop the updates e41e58e01f93206f0e4cd4d58c5a379cc3f96d7d, a490d3a9320f799c5330d989f51c636ccc2297de and enable the mailman checks 6464cb7bf7f5aa348b1153783b71b423b7a22d55 (drop commit) everything keeps working...
