From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: added passthru update script
Date: Sun, 03 Mar 2024 08:45:00 +0000
Message-ID: <292928.rc1510215662@nixpkgs.nixlore.dev>
In-Reply-To: <292928.rc1510182032@nixpkgs.nixlore.dev>
References: <292928@nixpkgs.nixlore.dev> <292928.rc1510182032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292928#discussion_r1510215662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal/update.sh b/pkgs/by-name/wa/warp-terminal/update.sh
> @@ -0,0 +1,37 @@
> [...]
> +}
> +
> +json_set() {
> +    jq --arg x "$2" "$1 = \$x" < "$dirname/versions.json" | sponge "$dirname/versions.json"
> +}
> +
> +# it's fine to use just the linux URL because the package also assumes the versioning is the same between darwin and linux
> +version=$(curl -Ls -o /dev/null -w %{url_effective} https://app.warp.dev/download\?package\=pacman 2>&1 | grep -oP -m 1 "(?<=v)[\d.\w]+" | head -1)

> I decided to keep it in because it's writing the same version to both, though if it's confusing I could remove it. And I tried not pulling the entire file, but otherwise it wouldn't get the final destination url. the `-I` flag is what that's supposed to do but it doesn't follow through all the redirects.

there is only one redirect. not all servers support HEAD, which is what -I is doing, and this one doesn't. however,
```
curl -s -o /dev/null -w %{redirect_url} 'https://app.warp.dev/download?package=pacman'
```
will get the redirect url. can wrap it in a loop as is done in the scripts below.

here is a proof of concept function that will resolve the url. started with `http` rather than `https` to get 2 redirects.
```bash
#!/usr/bin/env bash

set -e

err() {
    echo "$*" >&2
}

resolve_url() {
    local url="$1"
    local -i i max_redirects
    ((max_redirects = 15))
    for ((i = 0; i < max_redirects; i++)); do
        echo "round $i: ${url}"
        url="$(curl -s -o /dev/null -w %{redirect_url} "${url}")"
        [[ ${url} != *pkg.tar.zst ]] || break
    done
    ((i < max_redirects)) || { err "too many redirects"; exit 1; }
    echo "${url}"
}

resolve_url "http://app.warp.dev/download?package=pacman"

```
modified update.sh which checks version before downloading and updates darwin/linux independently
```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl jq moreutils nix-prefetch
#shellcheck shell=bash
set -eu -o pipefail

dirname="$(dirname "$0")"

err() {
    echo "$*" >&2
}

json_get() {
    jq -r "$1" < "$dirname/versions.json"
}

json_set() {
    jq --arg x "$2" "$1 = \$x" < "$dirname/versions.json" | sponge "$dirname/versions.json"
}

resolve_url() {
    local pkg sfx url
    local -i i max_redirects
    case "$1" in
        darwin)
            pkg=macos
            sfx=dmg
            ;;
        linux)
            pkg=pacman
            sfx=pkg.tar.zst
            ;;
        *)
            err "Unexpected download type: $1"
            exit 1
            ;;
    esac
    url="https://app.warp.dev/download?package=${pkg}"
    ((max_redirects = 15))
    for ((i = 0; i < max_redirects; i++)); do
        url=$(curl -s -o /dev/null -w '%{redirect_url}' "${url}")
        [[ ${url} != *.${sfx} ]] || break
    done
    ((i < max_redirects)) || { err "too many redirects"; exit 1; }
    echo "${url}"
}

get_version() {
    echo "$1" | grep -oP -m 1 '(?<=/v)[\d.\w]+(?=/)'
}

for sys in darwin linux; do
    url=$(resolve_url ${sys})
    version=$(get_version "${url}")
    if [[ ${version} != "$(json_get ".${sys}.version")" ]]; then
        sri=$(nix hash to-sri --type sha256 "$(nix-prefetch-url --type sha256 "${url}")")
        json_set ".${sys}.version" "${version}"
        json_set ".${sys}.hash" "${sri}"
    fi
done

```
