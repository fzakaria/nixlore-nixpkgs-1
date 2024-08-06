From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Tue, 06 Aug 2024 07:56:48 +0000
Message-ID: <331560.rc1705083160@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1704683444@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1704683444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1705083160
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -47,19 +51,67 @@ getAllOutputNames() {
> [...]
> +    printf "%s\n" "$*" >&"$NIX_LOG_FD"
> +}
> +
> +# All provided arguments are joined with a space then directed to $NIX_LOG_FD, if it's set.
> +# Corresponds to `Verbosity::lvlVomit` in the Nix source.
> +nixVomitLog() {
> +    if [[ -z ${NIX_LOG_FD-} ]] || [[ ${NIX_DEBUG:-0} -lt 7 ]]; then return; fi
> +    printf "%s\n" "$*" >&"$NIX_LOG_FD"

Yeah, `_nixLogLevels` is a bit overkill… Perhaps
```bash
# Print all arguments to the file descriptor specified in $NIX_LOG_FD if set,
# otherwise the function is no-op.
_nixLogToFd() {
    if [[ -z ${NIX_LOG_FD-} ]]; then
        return
    fi
    printf "%s\n" "$*" >&"$NIX_LOG_FD"
}

# All provided arguments are joined with a space then directed to $NIX_LOG_FD,
# if it’s set. Corresponds to `Verbosity::lvlError` in the Nix source.
nixErrorLog() {
    _nixLogToFd "$*"
}

# All provided arguments are joined with a space then directed to $NIX_LOG_FD,
# if it’s set. Corresponds to `Verbosity::lvlWarn` in the Nix source.
nixWarnLog() {
    if [[ ${NIX_DEBUG:-0} -lt 1 ]]; then return; fi
    _nixLogToFd "$*"
}

# …
```

This way, we can use `_nixLogToFd` for `setPhase` (in `showPhaseHeader`) and other higher-level structured log output that should go to `NIX_LOG_FD`.

Feel free to mark this conversation as resolved if it doesn’t click with you as well.
