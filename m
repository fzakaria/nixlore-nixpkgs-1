From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Mon, 05 Aug 2024 22:21:11 +0000
Message-ID: <331560.rc1704683444@nixpkgs.nixlore.dev>
In-Reply-To: <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.patch.d8fbb1621900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1704683444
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

Can we avoid duplicating the implementation if we add log levels as function parameters? What do you think about passing human-readable log level? E.g.
```bash
declare -r -A _nixLogLevels=(
	[error]=0
	[warn]=1
	[notice]=2
	[info]=3
	[talkative]=4
	[chatty]=5
	[debug]=6
	[vomit]=7
)

_nixLog() {
	local logLevelName=$1
	shift
	local logMessage=$*

	local logLevelIndex=${_nixLogLevels[$logLevelName]}

	if [[ -z ${NIX_LOG_FD-} ]]; then
		return
	fi

	# Temporarily use NIX_DEBUG to suppress logs until we figure out how to
	# properly integrate with Nix structured logs.
	if [[ ${NIX_DEBUG:-0} -lt $logLevelIndex ]]; then
		return
	fi

	printf "%s\n" "$logMessage" >&"$NIX_LOG_FD"
}
```
