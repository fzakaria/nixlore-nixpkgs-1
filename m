From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: log build hooks as they run
Date: Tue, 27 Feb 2024 01:05:56 +0000
Message-ID: <290081.rc1503505435@nixpkgs.nixlore.dev>
In-Reply-To: <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
References: <290081@nixpkgs.nixlore.dev> <290081.patch.ff372db9b4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290081#discussion_r1503505435
X-GitHub-Login: philiptaron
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

This is cute, but what's the damage just showing the log-viewing user what the hook value is directly? How many of these are there?
