From: "manipuladordedados" <manipuladordedados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emilua: refactor
Date: Fri, 26 Jan 2024 13:57:26 +0000
Message-ID: <283805.rc1467684528@nixpkgs.nixlore.dev>
In-Reply-To: <283805.rc1467614904@nixpkgs.nixlore.dev>
References: <283805@nixpkgs.nixlore.dev> <283805.rc1467614904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283805#discussion_r1467684528
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/setup-hook.sh b/pkgs/development/interpreters/emilua/setup-hook.sh
> @@ -0,0 +1,8 @@
> +addEmiluaLibPath () {
> +    if test -d "$1/lib/emilua-0.6"
> +    then
> +        export EMILUA_PATH="${EMILUA_PATH-}${EMILUA_PATH:+:}$1/lib/emilua-0.6"

This is the plugins folder, the software's structure requires that the folder does not contain the entire version name, so I can't use something like "/lib/@version@". Maybe creating a symlink? But wouldn't that make the code more bureaucratic and unnecessary? 
Also, once a new version is released, can't I simply change the script to the new version nomenclature?
