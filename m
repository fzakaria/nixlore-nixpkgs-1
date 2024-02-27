From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 02:55:00 +0000
Message-ID: <290081.rc1503569349@nixpkgs.nixlore.dev>
In-Reply-To: <290081.rc1503505435@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.rc1503505435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503569349
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -50,6 +50,42 @@ getAllOutputNames() {
> [...]
> +                # then add it to our output.
> +                if [[ -n "$hookExprLine" ]]; then
> +                    exprToOutput+="$hookExprLine\\n "
> +                fi
> +            done <<< "$hookExpr"
> +
> +            # And then remove the final, unnecessary, \n
> +            exprToOutput="${exprToOutput%%\\n }"

Not many. I only know of one, which is autoPatchelfHook. I ran `rg -U -t sh 'hook.?\+?=\(.\n'` to try to find other examples but I couldn't find any, though I'm not confidant that regex is all-inclusive. By far most hooks are either functions, or single-line `if [[ -z "${dontDoHookThing-}" ]]; then doHookThing; fi`. I am fine with splatting out potential multiline hooks, and autoPatchelfHook could easily be changed to do its multiline logic in its hook function instead of inline.
