From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretty-php: init at 0.4.92
Date: Thu, 13 Mar 2025 08:30:35 +0000
Message-ID: <389375.c2720367889@nixpkgs.nixlore.dev>
In-Reply-To: <389375@nixpkgs.nixlore.dev>
References: <389375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389375#issuecomment-2720367889
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol version check command is run in clean env:

```
    local versionOutput
    versionOutput="$(env \
        --chdir=/ \
        --argv0="$(basename "$1")" \
        --ignore-environment \
        "$@" 2>&1 \
        | sed -e 's|@storeDir@/[^/ ]*/|{{storeDir}}/|g' \
        || true)"
    if [[ "$versionOutput" =~ "$version" ]]; then
        echoPrefix="Successfully managed to"
    else
        echoPrefix="Did not"
    fi
    # The return value of this function is this variable:
    echo "$echoPrefix"
    # And in anycase we want these to be printed in the build log, useful for
    # debugging, so we print these to stderr.
    echo "$echoPrefix" find version "$version" in the output of the command \
        "$@" >&2
    echo "$versionOutput" >&2
}
```
https://github.com/NixOS/nixpkgs/blob/7a991710d80656bb520850ff8b9cdad2c9a5b3bb/pkgs/by-name/ve/versionCheckHook/hook.sh#L1C1-L22C2

`--ignore-environment` starts empty environment
