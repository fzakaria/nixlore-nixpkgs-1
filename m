From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Fri, 02 May 2025 18:13:53 +0000
Message-ID: <386513.rc2071981611@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc2070710326@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc2070710326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r2071981611
X-GitHub-Login: wolfgangwalther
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

> I guess it's because the syntax error require a missing EOF for the heredoc, which is only valid when taking account the whole line. Since it the doesn't happen before the `||` operator, it isn't caught by the kill command.

Ah, ok! So it's a demonstration of why we need the `kill`:) (for other, non-syntax errors, that is)
