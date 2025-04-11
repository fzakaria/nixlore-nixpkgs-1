From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 03:39:32 +0000
Message-ID: <397604.c2795757366@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2795757366
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can explain how my addition works Edit: OUTDATED

in the loop up top, it collects a beforeFlags and afterFlags (I didnt change this)

those are strings, made up of space appended values from --add-flags and --append-flags

Those are $1 and $2 to the addFlags function

Prior, it just treated those directly as arrays.

`before=($1) after=($2)`

Now, there is the arg2list function

```bash
arg2list() {
    local toset=$1
    shift 1
    eval "$toset=($@)"
}
# USAGE:    `arg2list before $1` where the name passed as 1st arg is the name of the local variable to set
```

We pass $1 and $2 _unescaped_ to these function calls, just like how we put them in () unescaped before

This allows them to expand as though they were a normal argument list to the arg2list function.

And then we grab the name of the local to set, shift 1 to get it out of the args, and do the $@ which has special behavior under expansion which keeps arguments grouped properly when expanded within `"` chars (inside an eval so we can set the local that was passed)

In this case, the key difference is that `"$@"` keeps the args expanded correctly together as one would expect, even when the `"$@"` arent directly on either side of it, such as in `eval "$toset=($@)"`. This ensures the created array has been expanded correctly, whereas putting them directly into the array did not.

This allows arguments passed to --add-flags to be treated _exactly_ as if they were normal shell arguments and then assigned to the local variable as an array.

Prior, it behaved more like an `--add-flag` than an `--add-flags` and if your single flag had a quoted string with a necessary space you were out of luck and had to use the regular makeWrapper. Using it as `--add-flag` like it worked before still works. Hence why I am reasonably confident this will break very few things if any, despite it being so ubiquitous, and this brings it in line with the more familiar pkgs.makeWrapper.

Previously impossible

`lib.escapeShellArgs [ "--add-flags" "--cmd 'lua somestuff'" ]`

`lib.escapeShellArgs [ "--add-flags" "--cmd" "--add-flags" "'lua somestuff'" ]`

This worked and still does

`lib.escapeShellArgs [ "--add-flags" "-u ${somepath}" ]`

And also this did and still does

`lib.escapeShellArgs [ "--add-flags" "-u" "--add-flags" "${somepath}" ]`
