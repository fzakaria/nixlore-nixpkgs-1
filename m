From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: force unaliased `rm` in default fixup (avoids prompt)
Date: Sun, 31 Mar 2024 21:24:22 +0000
Message-ID: <290775.rc1545804393@nixpkgs.nixlore.dev>
In-Reply-To: <290775.rc1542160891@nixpkgs.nixlore.dev>
References: <290775@nixpkgs.nixlore.dev> <290775.rc1542160891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290775#discussion_r1545804393
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -87,7 +87,7 @@ stripDirs() {
>          # be stripped, so ignore specifically this code.
>          [[ "$exit_code" = 123 || -z "$exit_code" ]] || (cat "$striperr" 1>&2 && exit 1)
>  
> -        rm "$striperr"
> +        rm -f "$striperr"

I tried to design a POC but it turns out to be surprisingly difficult to do this for a function sourced by an interactive shell.

test.sh:

```
foo () {
	echo foo
}

foo_subshell () (
	echo foo
)

foo_unalias () {
	unalias -a
	echo foo
}

foo_unalias_subshell () (
	unalias -a
	echo foo
)

foo_shopt () {
	shopt -u expand_aliases
	echo foo
	shopt -s expand_aliases
}

foo_shopt_subshell () (
	shopt -u expand_aliases
	echo foo
	shopt -s expand_aliases
)

```

Result:

```
$ alias echo="echo aliased"
$ source test.sh
$ foo
aliased foo
$ foo_subshell
aliased foo
$ foo_unalias
aliased foo
$ foo_unalias_subshell
aliased foo
$ foo_shopt
aliased foo
$ foo_shopt_subshell
aliased foo
$ echo hello
hello
```

Do you have any other ideas?

(Edit: I agree with your point btw, I just can't think of a nice way to do it :/ )
