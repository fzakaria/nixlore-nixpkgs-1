From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Wed, 22 Jan 2025 13:26:42 +0000
Message-ID: <370750.rc1925320735@nixpkgs.nixlore.dev>
In-Reply-To: <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev> <370750.patch.34539b291caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#discussion_r1925320735
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
> @@ -0,0 +1,93 @@
> [...]
> +  local path
> +  local pathParent
> +  local symlinkTarget
> +  local errorMessage
> +  local -i numDanglingSymlinks=0
> +  local -i numReflexiveSymlinks=0
> +
> +  # TODO(@connorbaker): This hook doesn't check for cycles in symlinks.

I think that's just fine. Writing a symlink cycle detector in bash seems not worth it to me. I asked Claude to help me write one and it gave me this, which is ...  directionally correct.

```bash
# Check if a symlink ($1) is broken
# Returns 0 if symlink is valid, 1 if broken
check_symlink() {
    local link="$1"
    local visited=()
    local current="$link"

    # Follow symlink chain
    while [[ -L "$current" ]]; do
        # Get the target
        target=$(readlink "$current")

        # If target is relative, make it absolute
        if [[ ! "$target" = /* ]]; then
            target="$(dirname "$current")/$target"
        fi

        # Check for self-reference
        [[ "$target" = "$current" ]] && return 1

        # Check for circular reference
        for v in "${visited[@]}"; do
            [[ "$v" = "$target" ]] && return 1
        done

        # Add current to visited
        visited+=("$current")

        # Update current to target
        current="$target"

        # Check if target exists
        [[ ! -e "$current" ]] && return 1
    done

    # If we get here, symlink chain is valid
    return 0
}
```
