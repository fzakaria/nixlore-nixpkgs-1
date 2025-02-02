From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] separateDebugInfo: don't create broken symlinks
Date: Sun, 02 Feb 2025 18:48:17 +0000
Message-ID: <378316.rc1938553576@nixpkgs.nixlore.dev>
In-Reply-To: <378316.rc1938474246@nixpkgs.nixlore.dev>
References: <378316@nixpkgs.nixlore.dev> <378316.rc1938474246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378316#discussion_r1938553576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
> @@ -43,10 +43,11 @@ _separateDebugInfo() {
> [...]
> -            $OBJCOPY --only-keep-debug "$i" "$dst/${id:0:2}/${id:2}.debug"
> -
> -            # Also a create a symlink <original-name>.debug.
> -            ln -sfn ".build-id/${id:0:2}/${id:2}.debug" "$dst/../$(basename "$i")"
> +            (
> +                $OBJCOPY --only-keep-debug "$i" "$dst/${id:0:2}/${id:2}.debug" &&
> +                # Also a create a symlink <original-name>.debug.
> +                ln -sfn ".build-id/${id:0:2}/${id:2}.debug" "$dst/../$(basename "$i")"

Ugh, TIL. Might be a little less confusing to set -e inside the subshell, but probably not important.
