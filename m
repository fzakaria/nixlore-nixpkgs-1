From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add an option to ignore warnings
Date: Thu, 09 May 2024 08:57:44 +0000
Message-ID: <310199.rc1595173423@nixpkgs.nixlore.dev>
In-Reply-To: <310199.rc1594690797@nixpkgs.nixlore.dev>
References: <310199@nixpkgs.nixlore.dev> <310199.rc1594690797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310199#discussion_r1595173423
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -33,13 +33,26 @@ let
>      }
>      trap on_exit EXIT
>  
> +    borgWrapper () {
> +      set +e
> +      borg "$@"
> +      local result=$?
> +      set -e

what do you mean affects the caller? I'm only restoring set -e, so this is expected.
If you meant that set +e line 37 could affect concurrent execution, apparently it does not:
```bash
set -e

fun () {
    set +e
    sleep 2
    false
    echo "false ignored in fun"
    set -e
}

fun2 () {
    sleep 1
    echo "here we know that fun has run set +e"
    false
    echo "we never get here"
}

fun | fun2
```
```
:!bash -x foo.sh
+ set -e
+ fun
+ set +e
+ sleep 2
+ fun2
+ sleep 1
+ echo 'here we know that fun has run set +e'
+ false
here we know that fun has run set +e
+ false
+ echo 'false ignored in fun'

le shell a retourné 1
```

About using a subshell, I think I can't define variables in subshells which are also available in the outer shell.
