From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix `substituteStream --replace-quiet` deprecation warning
Date: Tue, 06 Feb 2024 03:50:18 +0000
Message-ID: <286526.r1864231855@nixpkgs.nixlore.dev>
In-Reply-To: <286526@nixpkgs.nixlore.dev>
References: <286526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286526#pullrequestreview-1864231855
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion shouldn't carry much weight, but I think using fewer boolean variables would make the control flow easier to understand.

As an (untested) example:
```bash
    while (( "$#" )); do
        local mode="$1"
        case "$1" in
            --replace)
                # deprecated 2023-11-22
                # this will either get removed, or switch to the behaviour of --replace-fail in the future
                if [ -z "$_substituteStream_has_warned_replace_deprecation" ]; then
                    echo "substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. ($description)" >&2
                    _substituteStream_has_warned_replace_deprecation=1
                fi
                mode=--replace-warn
                ;&
            --replace-quiet|--replace-warn|--replace-fail)
                pattern="$2"
                replacement="$3"
                shift 3
                local savedvar
                savedvar="${!var}"
                eval "$var"'=${'"$var"'//"$pattern"/"$replacement"}'
                if [ "$pattern" != "$replacement" ]; then
                    if [ "${!var}" == "$savedvar" ]; then
                        if [ "$mode" == --replace-warn ]; then
                            printf "substituteStream(): WARNING: pattern %q doesn't match anything in %s\n" "$pattern" "$description" >&2
                        elif [ "$mode" == --replace-fail ]; then
                            printf "substituteStream(): ERROR: pattern %q doesn't match anything in %s\n" "$pattern" "$description" >&2
                            return 1
                        fi
                    fi
                fi
                ;;
```
