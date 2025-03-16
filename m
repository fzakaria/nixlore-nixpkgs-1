From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 16 Mar 2025 11:05:56 +0000
Message-ID: <386513.rc1997560571@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.e1e072bf0395@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.e1e072bf0395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997560571
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -10,7 +10,33 @@ function pytestCheckPhase() {
> [...]
> +    concatTo _pathsArray enabledTestPaths
> +    for path in "${_pathsArray[@]}"; do
> +        if [[ "$path" =~ "::" ]]; then
> +            flagsArray+=("$path")
> +        else
> +            # The `|| kill "$$"` trick propagates the errors from the process substitutiton subshell,
> +            # which is suggested by a StackOverflow answer: https://unix.stackexchange.com/a/217643
> +            readarray -t -O"${#flagsArray[@]}" flagsArray < <(@pythonCheckInterpreter@ - "$path" <<EOF || kill "$$")

Why do we need to use a process substitution subshell at all, wouldn't something like this work instead?
```bash
@pythonCheckInterpreter@ - "$path" <<EOF | readarray -t -O"${#flagsArray[@]}" flagsArray
import glob
....
```
