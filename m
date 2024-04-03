From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftc: pass -Xcc before -march
Date: Wed, 03 Apr 2024 04:08:01 +0000
Message-ID: <301103.rc1548886656@nixpkgs.nixlore.dev>
In-Reply-To: <301103.patch.9fd2efac0823@nixpkgs.nixlore.dev>
References: <301103@nixpkgs.nixlore.dev> <301103.patch.9fd2efac0823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301103#discussion_r1548886656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/wrapper.sh b/pkgs/development/compilers/swift/wrapper/wrapper.sh
> @@ -240,6 +240,11 @@ fi
>  # -target, which also happens to work with Swift.
>  if [[ -e $cc_wrapper/nix-support/add-local-cc-cflags-before.sh ]]; then
>      source $cc_wrapper/nix-support/add-local-cc-cflags-before.sh
> +    if [[ "${extraBefore[-1]}" =~ -march=.+ && "${extraBefore[-2]}" != "-Xcc" ]]; then
> +        last="${extraBefore[-1]}"
> +        extraBefore[-1]="-Xcc"
> +        extraBefore+=($last)
> +    fi

maybe extend the for loop below to handle `-march` anywhere in the array? still fragile if cc-wrapper adds more flags.
```bash
for ((i=0; i < ${#extraBefore[@]}; i++));do
    case "${extraBefore[i]}" in
    -target)
        i=$((i + 1))
        # On Darwin only, need to change 'aarch64' to 'arm64'.
        extraBefore[i]="${extraBefore[i]/aarch64-apple-/arm64-apple-}"
        # On Darwin, Swift requires the triple to be annotated with a version.
        # TODO: Assumes macOS.
        extraBefore[i]="${extraBefore[i]/-apple-darwin/-apple-macosx${MACOSX_DEPLOYMENT_TARGET:-11.0}}"
        ;;
    -march=*)
        [[ i -gt 0 && ${extraBefore[i-1]} == -Xcc ]] && continue
        extraBefore=(
            "${extraBefore[@]:0:i}"
            -Xcc
            "${extraBefore[@]:i:${#extraBefore[@]}}"
        )
        i=$((i + 1))
        ;;
    esac
done
```
