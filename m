From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 02 May 2025 18:10:30 +0000
Message-ID: <386513.rc2071978040@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc2070710326@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc2070710326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r2071978040
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -3,22 +3,64 @@
> [...]
> +    concatTo _pathsArray enabledTestPaths
> +    for path in "${_pathsArray[@]}"; do
> +        if [[ "$path" =~ "::" ]]; then
> +            flagsArray+=("$path")
> +        else
> +            # The `|| kill "$$"` trick propagates the errors from the process substitutiton subshell,
> +            # which is suggested by a StackOverflow answer: https://unix.stackexchange.com/a/217643
> +            readarray -t -O"${#flagsArray[@]}" flagsArray < <(@pythonCheckInterpreter@ - "$path" <<EOF || kill "$$")

> I'm afraid this doesn't work as expected,
> 
> In a [random hydra log](https://hydra.nixos.org/build/296020849/nixlog/1), I found this error:
> 
> ```
> /nix/store/l3797z8ybpgk14ara7z0ld4hsnrpnvyv-pytest-check-hook/nix-support/setup-hook: line 41: warning: command substitution: 1 unterminated here-document
> ```
> 
> This makes sense - the here doc starts in the subshell, but ends outside.
> 

I'll fix it this weekend.

> What I am confused about even more is the fact that this doesn't break the build at this stage, yet.

I guess it's because the syntax error require a missing EOF for the heredoc, which is only valid when taking account the whole line. Since it the doesn't happen before the `||` operator, it isn't caught by the `kill` command.
