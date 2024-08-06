From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Tue, 06 Aug 2024 15:47:29 +0000
Message-ID: <331560.rc1705766911@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1704683444@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1704683444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1705766911
X-GitHub-Login: philiptaron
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

I'm planning on doing more work in this area, and I'll leave it for then, especially since I'll be experimenting with structured logging.
