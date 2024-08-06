From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Tue, 06 Aug 2024 22:10:58 +0000
Message-ID: <318614.rc1706164958@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.64eaa6318185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706164958
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -313,16 +313,16 @@ appendToVar() {
> [...]
> -            return 1
> -        elif [[ "$type" =~ "declare -a" ]]; then
> -            useArray=true
> -        else
> -            useArray=false
> -        fi
> +    if type=$(declare -p "$1" 2> /dev/null); then
> +        case "${type#* }" in

Since Bash 4.4 we can use `${var@a}` to check variable attributes (e.g. `[[ ${var@a} == *a* ]]` to check that it’s an array, or equivalent pattern in `case` statement), and use the good ol’ `[[ -n ${var+x} ]]` to check that variable is defined. See https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html

Also applies to other cases where we check variable attributes.

Note that currently stdenv requires at least Bash ≥4 but I don’t think we require a particular minor version. Perhaps it’s time to explicitly require at least 4.4 (released in 2016) (use `"${BASH_VERSINFO[1]}"` to check that since `BASH_VERSINFO` is actually an array, see https://www.gnu.org/software/bash/manual/html_node/Bash-Variables.html#index-BASH_005fVERSINFO). See also https://mywiki.wooledge.org/BashFAQ/061
