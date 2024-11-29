From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix permitUserSite logic
Date: Fri, 29 Nov 2024 20:09:44 +0000
Message-ID: <360204.rc1863905460@nixpkgs.nixlore.dev>
In-Reply-To: <360204.patch.184848d76b1f@nixpkgs.nixlore.dev>
References: <360204@nixpkgs.nixlore.dev> <360204.patch.184848d76b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360204#discussion_r1863905460
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
> @@ -75,7 +75,7 @@ wrapPythonProgramsIn() {
>                                      --prefix PATH ':' "$program_PATH"
>                                      )
>  
> -                    if [ -z "$permitUserSite" ]; then
> +                    if [ -n "$permitUserSite" ]; then
>                          wrap_args+=(--set PYTHONNOUSERSITE "true")
>                      fi

What is wrong here?

AIUI: `-z` returns true for zero length strings, so by default we enable PYTHON__NO__USERSITE.
