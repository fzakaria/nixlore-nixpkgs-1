From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Sat, 24 Aug 2024 08:51:05 +0000
Message-ID: <335666.rc1729829216@nixpkgs.nixlore.dev>
In-Reply-To: <335666.rc1729565348@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev> <335666.rc1729565348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#discussion_r1729829216
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -387,11 +387,15 @@ appendToVar() {
> [...]
>  concatTo() {
>      local -n targetref="$1"; shift
> -    local name type
> -    for name in "$@"; do
> -        if type=$(declare -p "$name" 2> /dev/null); then
> +    local arg default name type
> +    for arg in "$@"; do
> +        IFS="=" read -r name default <<< "$arg"

Right, good point. Done. Works!
